import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:review_classifier/core/constants/app_constants.dart';
import 'package:review_classifier/models/analysis_session.dart';
import 'package:review_classifier/models/review_category.dart';

class SessionRepository {
  Box<String>? _box;

  Future<void> init() async {
    if (_box != null) return;
    _box = await Hive.openBox<String>(AppConstants.sessionsBoxName);
  }

  Future<List<AnalysisSession>> getAllSessions() async {
    await init();
    final sessions = <AnalysisSession>[];
    for (final key in _box!.keys) {
      if (key == AppConstants.activeSessionKey) continue;
      final session = await getSession(key as String);
      if (session != null) sessions.add(session);
    }
    sessions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sessions;
  }

  Future<AnalysisSession?> getSession(String id) async {
    await init();
    final raw = _box!.get(id);
    if (raw == null) return null;
    return AnalysisSession.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  Future<void> saveSession(AnalysisSession session) async {
    await init();
    await _box!.put(session.id, jsonEncode(session.toJson()));
    await setActiveSessionId(session.id);
  }

  Future<void> deleteSession(String id) async {
    await init();
    await _box!.delete(id);
    final active = await getActiveSessionId();
    if (active == id) {
      await clearActiveSessionId();
    }
  }

  Future<void> clearAll() async {
    await init();
    await _box!.clear();
    await clearActiveSessionId();
  }

  Future<String?> getActiveSessionId() async {
    await init();
    return _box!.get(AppConstants.activeSessionKey);
  }

  Future<void> setActiveSessionId(String id) async {
    await init();
    await _box!.put(AppConstants.activeSessionKey, id);
  }

  Future<void> clearActiveSessionId() async {
    await init();
    await _box!.delete(AppConstants.activeSessionKey);
  }

  Future<AnalysisSession?> getActiveSession() async {
    final id = await getActiveSessionId();
    if (id == null) return null;
    return getSession(id);
  }

  AnalysisSession createDraftSession({String? appName}) {
    final now = DateTime.now();
    return AnalysisSession(
      id: now.millisecondsSinceEpoch.toString(),
      createdAt: now,
      status: SessionStatus.draft,
      reviewCount: 0,
      appName: appName,
    );
  }
}
