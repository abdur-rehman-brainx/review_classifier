import 'dart:convert';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:review_classifier/core/constants/app_constants.dart';
import 'package:review_classifier/core/utils/aggregation_utils.dart';
import 'package:review_classifier/models/analysis_session.dart';
import 'package:review_classifier/models/review_category.dart';

class ExportService {
  Future<File> exportCsv(AnalysisSession session) async {
    final buffer = StringBuffer()
      ..writeln(
        'client_review_id,category,sentiment,severity,severity_band,theme,summary,original_text',
      );
    for (final r in session.reviews) {
      if (r.failed) continue;
      final c = r.classification;
      buffer.writeln([
        r.clientReviewId,
        c.category.displayLabel,
        c.sentiment.displayLabel,
        c.severity,
        severityBandLabel(c.severity),
        _escapeCsv(c.theme),
        _escapeCsv(c.summary),
        _escapeCsv(r.text),
      ].join(','));
    }
    return _writeFile('reviews_${session.id}.csv', buffer.toString());
  }

  Future<File> exportJson(AnalysisSession session) async {
    final payload = {
      'session': session.toJson(),
      'groups': {
        'highPriority': AggregationUtils.buildThemeGroups(
          session.reviews,
          ReviewCategory.highPriorityIssue,
        ),
        'featureRequests': AggregationUtils.buildThemeGroups(
          session.reviews,
          ReviewCategory.featureRequest,
          sortBySeverity: false,
        ),
      },
      'categoryCounts': session.categoryCounts.map(
        (k, v) => MapEntry(k.name, v),
      ),
      'insights': session.insights?.toJson(),
    };
    return _writeFile(
      'session_${session.id}.json',
      const JsonEncoder.withIndent('  ').convert(payload),
    );
  }

  Future<File> exportPdf(AnalysisSession session) async {
    final pdf = pw.Document();
    final date = DateFormat.yMMMd().format(session.createdAt);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(AppConstants.appName, style: pw.TextStyle(fontSize: 24)),
          ),
          pw.Text('Analysis Report — $date'),
          pw.SizedBox(height: 12),
          pw.Text('Total reviews: ${session.reviews.length}'),
          pw.Text(
            'High priority: ${session.countByCategory(ReviewCategory.highPriorityIssue)} | '
            'Regular: ${session.countByCategory(ReviewCategory.regularPriorityIssue)} | '
            'Features: ${session.countByCategory(ReviewCategory.featureRequest)} | '
            'Positive: ${session.countByCategory(ReviewCategory.positiveReview)}',
          ),
          if (session.insights != null) ...[
            pw.SizedBox(height: 16),
            pw.Header(level: 1, child: pw.Text('Executive Summary')),
            pw.Text(session.insights!.executiveSummary),
          ],
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Top Issues')),
          ...AggregationUtils.topIssues(session.reviews, limit: 10).map(
            (g) => pw.Bullet(
              text: '${g.theme} (${g.count}) — max severity ${g.maxSeverity}',
            ),
          ),
          pw.SizedBox(height: 16),
          pw.Header(level: 1, child: pw.Text('Reviews')),
          ...session.reviews.where((r) => !r.failed).take(50).map(
                (r) => pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      r.classification.theme,
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(
                      '${r.classification.category.displayLabel} · '
                      '${r.classification.sentiment.displayLabel} · '
                      'Severity ${r.classification.severity}',
                    ),
                    pw.Text(r.classification.summary),
                    pw.Divider(),
                  ],
                ),
              ),
        ],
      ),
    );

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/report_${session.id}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<File> _writeFile(String name, String content) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$name');
    await file.writeAsString(content);
    return file;
  }

  String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
