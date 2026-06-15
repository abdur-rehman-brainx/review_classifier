# Review Classifier — UX Flow & Wireframes

| Field | Value |
|-------|-------|
| **Document Version** | 1.0 |
| **Status** | Ready for Architecture (#3) & Implementation (#4) |
| **Source PRD** | `docs/PRD.md` v1.0 |
| **Platform** | Flutter mobile (iOS/Android), portrait-first |
| **Last Updated** | June 3, 2026 |

This document defines information architecture, user journeys, navigation intent, per-screen UX specifications, ASCII wireframes, design system guidance, responsive behavior, error UX, and PRD traceability. It is the single UX source of truth for designers and Flutter engineers. **No Flutter code** is included.

---

## Table of Contents

1. [Information Architecture](#1-information-architecture)
2. [User Journey](#2-user-journey)
3. [Navigation Model](#3-navigation-model)
4. [Per-Screen UX Specifications](#4-per-screen-ux-specifications)
5. [ASCII Wireframes](#5-ascii-wireframes)
6. [Mermaid Diagrams](#6-mermaid-diagrams)
7. [Design System Notes](#7-design-system-notes)
8. [Responsive & Platform](#8-responsive--platform)
9. [Error & Edge Cases UX](#9-error--edge-cases-ux)
10. [Alignment Checklist](#10-alignment-checklist)
11. [UX Decisions on Open Questions](#11-ux-decisions-on-open-questions)

---

## 1. Information Architecture

### 1.1 App Structure Overview

Review Classifier is organized around **analysis sessions**: each import → classify → explore → export cycle produces one persisted session. The mental model is **triage a batch**, not continuous monitoring.

```
Review Classifier
├── Shell (persistent chrome)
│   ├── Top app bar (context title, session chip, overflow)
│   ├── Primary destination bar (bottom nav, 5 tabs)
│   └── Optional: Settings (modal / pushed route)
├── Session context (global to most screens)
│   └── Active session selector + status badges
├── Primary destinations (always in bottom nav)
│   ├── Dashboard
│   ├── Import Reviews
│   ├── Reviews (tabbed)
│   ├── AI Insights
│   └── Export
└── Secondary destinations (stack push from Dashboard / Reviews / deep context)
    ├── Analysis Progress
    ├── High Priority Issues
    ├── Feature Requests
    └── Positive Feedback
```

### 1.2 Navigation Map

| Level | Destinations | Access pattern |
|-------|--------------|----------------|
| **Primary** | Dashboard, Import, Reviews, Insights, Export | Bottom navigation bar (5 items) |
| **Secondary** | High Priority Issues, Feature Requests, Positive Feedback | Dashboard cards/lists, Reviews overflow, or programmatic filter handoff |
| **Transient** | Analysis Progress | Auto-push after Analyze; back blocked or discouraged while processing |
| **Utility** | Settings, Review Detail (bottom sheet or full-screen) | App bar overflow, row tap, card tap |
| **System** | Share sheet, file picker, confirmation dialogs | Platform native |

### 1.3 Primary Flows

| Flow ID | Name | Steps (high level) |
|---------|------|-------------------|
| **PF-01** | First-time analysis | Settings (API key) → Import → Confirm → Progress → Dashboard → optional Insights → Export |
| **PF-02** | Return user / saved session | Dashboard → session selector → browse Reviews / grouped screens → Export |
| **PF-03** | Drill-down from aggregate | Dashboard top issue → High Priority (theme filter) → Review detail |
| **PF-04** | Partial failure recovery | Progress (partial) → Dashboard banner → failed list / retry → Insights when complete enough |
| **PF-05** | Regenerate insights | Insights → confirm overwrite → loading → success |

### 1.4 Secondary Flows

- **Change session** from Dashboard or global session chip without leaving current tab (data refreshes in place).
- **Import while viewing old session**: Import always starts a **new** session; Dashboard shows banner if another session is still processing.
- **Browse by category** via Reviews tabs vs. grouped theme screens (two complementary lenses).
- **Export from any completed session** via Export tab with session pre-selected to active session.

---

## 2. User Journey

### 2.1 End-to-End Journey (Happy Path)

**Persona:** Alex (Product Manager), weekly post-release triage.

1. **Open app** — Lands on Dashboard. If no API key, blocking prompt routes to Settings; user saves masked key.
2. **Empty dashboard** — Illustration explains value; primary CTA **Import reviews** switches bottom nav to Import.
3. **Import** — Alex pastes 80 reviews; parser shows **80 reviews ready**. Cost hint in confirmation dialog; taps **Analyze**.
4. **Analysis Progress** — Linear progress `42/80`, batch indicator, reassuring copy. On completion, snackbar + auto-navigate to Dashboard after 1.5s (skippable via **View dashboard**).
5. **Dashboard** — Category donut and sentiment bar populate; top 5 issues and top 5 features visible. Session chip shows `Jun 3 · 80 reviews`.
6. **Drill-down** — Taps **Camera Crash** in top issues → High Priority Issues with theme expanded/filtered.
7. **Review detail** — Opens bottom sheet with original text + AI summary, severity, theme.
8. **AI Insights** — Switches tab; reads executive summary and recommendations; optional pull-to-refresh if data stale.
9. **Export** — Selects PDF, preview metadata, **Share** via system sheet to leadership.

**Time-to-first-insight target (PRD):** ≤ 5 minutes for 100 reviews on good network — Progress screen must minimize anxiety during wait.

### 2.2 Journey Variants

| Variant | Trigger | UX response |
|---------|---------|-------------|
| CSV import | User picks file | File picker → validation → preview 3 rows → Analyze |
| Partial failure | 3 reviews fail classification | Progress ends in **Partial Failure**; Dashboard badge `3 need retry`; retry from Progress or Dashboard banner |
| Cancel mid-run | User taps Cancel on Progress | Confirm dialog; retain completed items; session status `partialFailure` or `completed` with gap list |
| Offline revisit | No network | All completed session screens work; Export and new Analyze show offline banner |
| No session | Fresh install | Dashboard empty state only; bottom nav other tabs show contextual empty states tied to Import CTA |

### 2.3 Emotional Design Notes

- **Progress screen:** Reduce uncertainty — show counts, rate-limit messages, and explicit **what happens next**.
- **Dashboard:** Confidence — numbers match detail screens (single source of truth).
- **High Priority:** Urgency without alarmism — severity color, not red flash animations.
- **Positive Feedback:** Balance tone — celebrate themes without dismissing negative majority on same session.
- **Export:** Professional output — user feels ready to email PDF without editing.

---

## 3. Navigation Model

### 3.1 GoRouter Route Names (Intent Only)

Routes are **stable identifiers** for v1; deep linking is optional but names must not change post-launch.

| Route name | Path pattern | Screen |
|------------|--------------|--------|
| `dashboard` | `/` | Dashboard |
| `import` | `/import` | Import Reviews |
| `analysisProgress` | `/analysis/:sessionId` | Analysis Progress |
| `reviews` | `/reviews` | Reviews (tabbed) |
| `reviewsWithTab` | `/reviews/:tab` | Reviews with tab pre-selected |
| `highPriorityIssues` | `/issues/high` | High Priority Issues |
| `featureRequests` | `/issues/features` | Feature Requests |
| `positiveFeedback` | `/issues/positive` | Positive Feedback |
| `insights` | `/insights` | AI Insights |
| `export` | `/export` | Export |
| `settings` | `/settings` | Settings (cross-cutting) |
| `reviewDetail` | `/review/:clientReviewId` | Review detail (sheet or page) |

**Query parameters (handoff):**

- `theme` — filter grouped/issue screens and Reviews search
- `sessionId` — force session context when opening from notification (future)
- `source` — analytics-safe breadcrumb (`dashboard`, `reviews`, etc.)

### 3.2 Shell Composition

```
┌─────────────────────────────────────┐
│ AppBar: title | session chip | ⋮    │
├─────────────────────────────────────┤
│                                     │
│         Child route (stack)         │
│                                     │
├─────────────────────────────────────┤
│ [Dashboard][Import][Reviews][★][Out]│  ← BottomNavigationBar (5)
└─────────────────────────────────────┘
```

- **Bottom nav visible on:** Dashboard, Import, Reviews, Insights, Export.
- **Bottom nav hidden on:** Analysis Progress (full-bleed focus), Review detail if full-screen, Settings.
- **No drawer in v1** — all wayfinding via bottom nav + Dashboard hubs + app bar back.

### 3.3 Stack vs Tab Behavior

| Pattern | Usage |
|---------|--------|
| **Stateful shell** | Bottom nav preserves scroll position per tab where possible |
| **Push** | Secondary issue screens, Analysis Progress, Settings |
| **Modal bottom sheet** | Review detail (default phone); full-screen push on tablet optional |
| **Replace** | After Analyze → Progress (`pushReplacement` or equivalent) to prevent back stack to stale import |

### 3.4 Deep Link Intent (v1 Optional)

| URI example | Behavior |
|-------------|----------|
| `reviewclassifier://import` | Open Import tab |
| `reviewclassifier://session/{id}/dashboard` | Load session, show Dashboard |
| `reviewclassifier://session/{id}/issues/high?theme=Camera%20Crash` | High Priority filtered |

If deep links ship in v1.1, route table above remains unchanged.

### 3.5 Session Context Bar

A compact **session chip** in the app bar (all primary tabs except Import during draft):

- Label: `{date} · {count} reviews` or user-provided app name from JSON import
- Tap opens **session picker** bottom sheet (newest first, swipe-to-delete with confirm)
- Badge overlays: processing spinner, partial failure warning icon

---

## 4. Per-Screen UX Specifications

Cross-cutting **Settings** is documented here because it gates Analyze (US-SET-01/02) even though it is not one of the nine PRD feature screens.

### 4.1 Dashboard

**Purpose:** Session health at a glance — counts, charts, top themes, navigation hub.

**Entry points:** App launch default route `/`; bottom nav **Dashboard**; auto-redirect from Analysis Progress on success.

**Exit points:** Bottom nav; tap top issue → `highPriorityIssues` or `reviewsWithTab`; tap top feature → `featureRequests`; **Import** CTA on empty state → `import`.

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | Title "Dashboard"; session chip; overflow (Settings, delete session) |
| **Status banner** (conditional) | In-progress analysis, partial failure, offline read-only |
| **Hero metrics row** | Total reviews; 4 category chips with counts |
| **Charts row** | Category distribution (donut); sentiment bar chart |
| **Top issues section** | Up to 5 theme rows with severity + count |
| **Top features section** | Up to 5 theme rows with count |
| **Quick links row** | Text buttons: High Priority · Features · Positive |
| **FAB** | None (Import via empty CTA or bottom nav) |

#### Key components & states

| State | UI |
|-------|-----|
| **Empty** | Illustration, headline "No analysis yet", body copy, primary button **Import reviews** |
| **Loading** | Shimmer on metric chips and chart placeholders |
| **Success** | Full metrics; charts interactive (tap segment → Reviews with filter) |
| **Processing (another job)** | Show last completed session data + indeterminate banner "Analyzing 12/80…" with tap to Progress |
| **Partial failure** | Badge on hero: "3 reviews failed" → navigates to retry affordance |
| **Error** | Rare (local DB); full-page error with **Retry** |

#### Interactions & gestures

- Pull-to-refresh recomputes aggregates from local store (not API).
- Tap chart segment → Reviews tab with category filter.
- Tap top issue row → `highPriorityIssues?theme={}`.
- Long-press session chip → quick session list (same as tap).

#### Microcopy examples

- Empty headline: **"Turn reviews into action"**
- Empty body: **"Import up to 100 app store reviews. We'll classify them by priority, sentiment, and theme."**
- Partial banner: **"3 reviews couldn't be classified. Tap to retry."**
- Section title: **"Top issues"** / **"Most requested features"**

#### Accessibility

- Charts paired with **accessible list** duplicate below fold or in semantics-only node (NFR-U02).
- Category chips: `Semantics(label: 'High priority issues, 12 reviews')`.
- Minimum touch target 48dp on all tappable rows.
- Donut segments: minimum 4.5:1 contrast for slice borders; do not rely on color alone — show numeric labels.

---

### 4.2 Import Reviews

**Purpose:** Ingest 1–100 reviews via paste, CSV, or JSON; validate; start analysis.

**Entry points:** Bottom nav **Import**; Dashboard empty CTA; app bar **New analysis** when session exists.

**Exit points:** **Analyze** → `analysisProgress`; back to Dashboard without analyzing preserves draft locally (optional discard confirm).

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "Import reviews" |
| **Segmented control** | Paste \| CSV \| JSON |
| **Input area** | Paste: multiline field; CSV/JSON: file picker + file name chip |
| **Parser options** (Paste) | Collapsible "Split options" — delimiter help |
| **Preview strip** | Parsed count badge; first 3 review snippets (CSV/JSON) |
| **Validation strip** | Warnings/errors inline |
| **Sticky footer** | Review count summary + primary **Analyze** |

#### Key components & states

| State | UI |
|-------|-----|
| **Idle** | Empty field; Analyze disabled |
| **Parsing** | Brief spinner on count badge |
| **Valid** | Green count "80 reviews ready"; Analyze enabled |
| **Warning** | Amber: count > 100 or < 1; Analyze disabled |
| **Invalid file** | Red error card with row/column (CSV) or JSON path |
| **No API key** | Analyze disabled; inline link **Add API key in Settings** |

#### Interactions & gestures

- Paste field grows to max 40% viewport then scrolls internally.
- CSV/JSON: `file_picker` → validate → preview.
- **Analyze** → confirmation dialog (count + cost estimate + PII disclaimer checkbox on first run only).
- Delimiter settings (OQ-02): default double newline; advanced: `---`, numbered list regex — stored in Settings.

#### Microcopy examples

- Count valid: **"80 reviews ready to analyze"**
- Over limit: **"Maximum 100 reviews per session. Remove 5 to continue."**
- Confirm title: **"Analyze 80 reviews?"**
- Confirm body: **"Estimated cost: ~$0.12–0.18 (gpt-4o-mini). Review text is sent to OpenAI."**
- First-run disclaimer: **"Reviews may contain personal information. Only import data you are allowed to process."**

#### Accessibility

- `TextField` with `semanticsLabel: 'Review text input'`.
- Error announcements via `Semantics(liveRegion: true)`.
- Segmented control: each tab ≥ 48dp height.

---

### 4.3 Analysis Progress

**Purpose:** Transparent batch classification progress; cancel, retry, resume.

**Entry points:** Post-Analyze navigation; banner tap from Dashboard.

**Exit points:** Auto → Dashboard; **View dashboard** (enabled when ≥1 classified); Cancel → back to Import with partial saved.

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "Analysis" + close (disabled while cancelling) |
| **Hero** | Large circular or linear progress `completed / total` |
| **Status line** | Queued / Processing / Completed / Partial failure / Failed |
| **Batch detail** | "Batch 3 of 8" subtext |
| **Rate limit card** (conditional) | Countdown retry message |
| **Failed list** (conditional) | Expandable list of failed IDs with one-line error |
| **Bottom actions** | Cancel (secondary); Retry failed (when applicable); View dashboard (primary when done) |

#### Key components & states

| State | UI |
|-------|-----|
| **Queued** | Indeterminate pulse; copy "Preparing…" |
| **Processing** | Determinate progress; animated |
| **Completed** | Success check; auto-navigate countdown 3s |
| **Partial failure** | Warning icon; Retry failed enabled |
| **Failed** | Full failure; **Back to import** + support hint for API key |
| **Cancelled** | Summary "Stopped at 45/80"; partial saved message |

#### Interactions & gestures

- Cancel → confirm **"Stop remaining reviews?"** — retains completed (OQ-12).
- Retry failed → re-queues only failed `clientReviewId`s.
- App kill resume: on reopen, route restores Progress if session `processing`.

#### Microcopy examples

- Processing: **"Classifying review 42 of 80…"**
- Rate limit: **"Rate limited by OpenAI. Retrying in 8s…"**
- Partial: **"77 of 80 complete. 3 need another try."**
- Cancel confirm: **"Completed reviews are saved. Remaining 35 will not be sent."**

#### Accessibility

- `Semantics(value: '42 of 80 reviews classified')` on progress.
- Announce state changes (Completed, Partial failure).
- Cancel and Retry: 48dp minimum; not icon-only without tooltip.

---

### 4.4 Reviews (Tabbed)

**Purpose:** Flat browsable list of all classified reviews with category tabs and detail drill-down.

**Entry points:** Bottom nav **Reviews**; chart segment from Dashboard; handoff `reviewsWithTab`.

**Exit points:** Review detail sheet; optional navigate to grouped screen from overflow menu.

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "Reviews" + search icon (v1 nice-to-have) |
| **Tab bar** | All \| High Priority \| Regular \| Features \| Positive (badges with counts) |
| **Sort/filter bar** | Sort: Severity ↓ (default); optional theme filter chip |
| **List body** | `ReviewCard` list |
| **Empty per tab** | Tab-specific message |

#### Review card composition

- Leading: category icon in semantic color container
- Title line: AI **summary** (max 2 lines ellipsized)
- Subtitle: **theme** · severity label (High/Medium/Low) · sentiment icon
- Trailing: chevron
- Optional: star rating from metadata

#### Key components & states

| State | UI |
|-------|-----|
| **Empty session** | Global empty → Import CTA |
| **Empty tab** | "No high priority issues in this session" |
| **Loading** | Skeleton cards |
| **Success** | Scrollable list, sticky tab bar |
| **Search (nice-to-have)** | Filter by theme keyword inline |

#### Interactions & gestures

- Tap card → review detail bottom sheet (original text + all AI fields).
- Swipe not used for delete in v1.
- Tab swipe supported (scrollable tab bar on narrow phones).
- Pull-to-refresh: reload local session only.

#### Microcopy examples

- Tab All empty: **"No classified reviews yet. Run an analysis from Import."**
- Detail header: **"Original review"** / **"AI classification"**

#### Accessibility

- Tabs: `TabBar` with semantic labels including counts.
- Cards: merge child semantics — one focusable node per card.
- Sentiment: icon + text label, not color-only.

---

### 4.5 High Priority Issues

**Purpose:** Theme-grouped view of critical issues for engineering triage.

**Entry points:** Dashboard top issues, quick link, `reviews` overflow; route `/issues/high`.

**Exit points:** Expand → review cards → detail; **See all in Reviews** with filters.

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "High priority issues" + back |
| **Summary strip** | Total issues · group count |
| **Filter chip** (optional handoff) | Theme filter from deep link |
| **Grouped list** | Expandable `ThemeGroupCard` |
| **FAB** | None |

#### Theme group card

- Header: theme name, count badge, max severity pill, avg severity subtext
- Optional OQ-06: severity mismatch hint if category high but severity < 7
- Body (expanded): contributing review cards (summary + severity)

#### Key components & states

| State | UI |
|-------|-----|
| **Empty** | "No high priority issues — good sign for this batch." |
| **Loading** | Skeleton groups |
| **Success** | Sorted groups per PRD 11.3 |
| **Filtered empty** | "No groups match 'Camera Crash'" |

#### Interactions & gestures

- Tap header toggles expand/collapse; accordion mode optional (one open at a time on phone).
- Tap review → detail sheet.
- **View in Reviews** text button applies tab + theme filter.

#### Microcopy examples

- Group header: **"Camera Crash"** · **"8 reviews"** · **"Severity: High (9)"**
- Mismatch hint: **"Severity lower than typical for high priority — worth a second look."**

#### Accessibility

- Expandable: `Semantics(button: true, expanded: true/false)`.
- Severity announced as "High, 9 out of 10".

---

### 4.6 Feature Requests

**Purpose:** Theme-grouped feature demand for roadmap input.

**Entry points:** Dashboard top features, quick link; route `/issues/features`.

**Exit points:** Same as High Priority — detail, Reviews handoff.

#### Layout zones

Same pattern as §4.5 with category-specific copy and **no severity mismatch** hint. Sort by count desc only.

#### Key components & states

| State | UI |
|-------|-----|
| **Empty** | "No feature requests found in this session." |
| **Success** | Groups with representative summary quote in header |

#### Microcopy examples

- Summary line in group: **"Most mentioned: dark mode for reading at night"**
- CTA: **"Open in Reviews"**

#### Accessibility

- Identical expandable semantics as §4.5.

---

### 4.7 Positive Feedback

**Purpose:** Theme-grouped praise and positive sentiment patterns.

**Entry points:** Dashboard quick link; route `/issues/positive`.

**Exit points:** Detail sheet; Reviews filtered to Positive tab.

#### Layout zones

Same grouped pattern; optional subtle celebratory illustration on empty (not blocking).

#### Key components & states

| State | UI |
|-------|-----|
| **Empty** | "No positive reviews in this batch. Check other tabs for feedback." |
| **Success** | Sentiment chip predominantly Positive |

#### Microcopy examples

- Section intro: **"What users love"**
- Group: **"Great customer support"** · **"5 reviews"**

#### Accessibility

- Avoid overly festive motion; screen reader neutral labels.

---

### 4.8 AI Insights

**Purpose:** Executive narrative and recommendations for stakeholders.

**Entry points:** Bottom nav **Insights**; post-classification prompt snackbar optional.

**Exit points:** Regenerate flow; Export pre-fill; share text snippet (v1.1).

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "AI insights" + regenerate icon |
| **Stale banner** (conditional) | Reviews changed since generation |
| **Executive summary** | Card with 2–4 paragraphs |
| **Sentiment overview** | Horizontal stacked bar or 3-up percentages |
| **Recommendations** | Bulleted cards with priority chips (High/Medium/Low) |
| **Footer actions** | **Regenerate insights** (secondary, full width) |

#### Key components & states

| State | UI |
|-------|-----|
| **Not generated** | CTA **Generate insights** (calls API once) |
| **Loading** | Skeleton paragraphs + spinner on first load |
| **Success** | Full content |
| **Error** | Retry + message (401 → Settings link) |
| **Stale** | Banner + regenerate |

#### Interactions & gestures

- Pull-to-refresh regenerates (with confirm if prior exists).
- Regenerate → dialog warns overwrite (OQ-09: v1 overwrite single copy).
- Scroll long content; recommendations as tappable expand for long descriptions.

#### Microcopy examples

- Generate CTA: **"Create executive summary"**
- Regenerate warn: **"This replaces the current insights for this session."**
- 401: **"OpenAI rejected the API key. Check Settings."**

#### Accessibility

- Headings: `Semantics(header: true)` for Executive Summary, Recommendations.
- Priority chips include text not color alone.

---

### 4.9 Export

**Purpose:** Share session results as PDF, CSV, or JSON.

**Entry points:** Bottom nav **Export**; optional shortcut from Insights app bar.

**Exit points:** System share sheet / save picker; return to prior tab.

#### Layout zones

| Zone | Content |
|------|---------|
| **App bar** | "Export" |
| **Session summary card** | Date, count, status |
| **Format selector** | Radio or segmented: PDF \| CSV \| JSON |
| **Format description** | Bullet what is included |
| **Preview toggle** (PDF) | Optional thumbnail first page |
| **Sticky CTA** | **Export & share** |

#### Key components & states

| State | UI |
|-------|-----|
| **Disabled** | Analysis in progress — greyed with explanation |
| **Ready** | Format selectable |
| **Generating** | Modal progress "Building PDF…" |
| **Success** | Share sheet opens |
| **Error** | OOM / write failure with retry |

#### Interactions & gestures

- Format change updates description bullets live.
- Export uses active session from global context.
- Double-tap prevention on CTA while generating.

#### Microcopy examples

- PDF desc: **"Dashboard summary, top themes, insights, and appendix of reviews."**
- Disabled: **"Export unlocks when analysis finishes."**
- Filename hint: **"review_classifier_{date}.pdf"**

#### Accessibility

- Radio list: full-row tap targets.
- Progress dialog: `Semantics(label: 'Generating export')`.

---

### 4.10 Settings (Cross-Cutting)

**Purpose:** API key, model, limits, data management (FR-070/071).

**Entry:** App bar overflow on any primary screen.

**Fields:** API key (masked), model dropdown, max reviews (read-only 100 in v1), delimiter default, **Clear all data** (double confirm).

---

## 5. ASCII Wireframes

Wireframes use a **360×800 logical phone** frame. `[...]` indicates scrollable content.

### 5.1 Dashboard

```
┌──────────────────────────────────────┐
│ ☰  Dashboard          [Jun 3·80 ▼] ⋮ │
├──────────────────────────────────────┤
│ ⚠ 3 reviews need retry          [>] │  ← optional banner
├──────────────────────────────────────┤
│  TOTAL          CATEGORY CHIPS       │
│  ┌────┐   [High 12][Reg 28][Feat 8] │
│  │ 80 │   [Positive 32]              │
│  └────┘                              │
├──────────────────────────────────────┤
│  Category          Sentiment         │
│  ┌─────────┐      ┌──────────────┐  │
│  │ (donut) │      │ ▂▄▆ Positive │  │
│  │ chart   │      │ ▂▃▅ Negative │  │
│  └─────────┘      └──────────────┘  │
├──────────────────────────────────────┤
│  Top issues                    See all│
│  ┌────────────────────────────────┐  │
│  │ ● Camera Crash    Sev 9   (8) >│  │
│  │ ● Login failure   Sev 8   (5) >│  │
│  │ ...                            │  │
│  └────────────────────────────────┘  │
│  Top features                  See all│
│  ┌────────────────────────────────┐  │
│  │ ○ Dark mode                  (6)│  │
│  └────────────────────────────────┘  │
│  [High Priority] [Features] [Positive] │
├──────────────────────────────────────┤
│ [🏠] [⬆Import] [📋] [✨] [↗Export]   │
└──────────────────────────────────────┘
```

### 5.2 Import Reviews

```
┌──────────────────────────────────────┐
│ ←  Import reviews                     │
├──────────────────────────────────────┤
│  [ Paste | CSV | JSON ]              │
├──────────────────────────────────────┤
│ ┌──────────────────────────────────┐ │
│ │ Paste review text here...        │ │
│ │                                  │ │
│ │                                  │ │
│ └──────────────────────────────────┘ │
│  ⚙ Split options (blank line)        │
│  ┌──────────────────────────────────┐ │
│ │ ✓ 80 reviews ready               │ │
│ └──────────────────────────────────┘ │
│  Preview: "Love the new design..."   │
├──────────────────────────────────────┤
│  80 reviews · Ready                  │
│  ┌──────────────────────────────────┐ │
│  │         ANALYZE                  │ │
│  └──────────────────────────────────┘ │
├──────────────────────────────────────┤
│ [🏠] [⬆Import] [📋] [✨] [↗Export]   │
└──────────────────────────────────────┘
```

### 5.3 Analysis Progress

```
┌──────────────────────────────────────┐
│ Analysis                        ✕    │
├──────────────────────────────────────┤
│                                      │
│            ┌──────────┐              │
│            │  42/80   │              │
│            │  ████░░  │              │
│            └──────────┘              │
│      Classifying review 42 of 80     │
│           Batch 3 of 8               │
│                                      │
│  ┌────────────────────────────────┐  │
│  │ ⏳ Rate limited. Retry in 8s   │  │
│  └────────────────────────────────┘  │
│                                      │
│  Failed (3)                    [v]   │
├──────────────────────────────────────┤
│  [ Cancel ]    [ Retry failed ]      │
│  ┌──────────────────────────────────┐ │
│  │      View dashboard              │ │
│  └──────────────────────────────────┘ │
└──────────────────────────────────────┘
  (no bottom nav)
```

### 5.4 Reviews (Tabbed)

```
┌──────────────────────────────────────┐
│  Reviews                          🔍 │
├──────────────────────────────────────┤
│ All│High│Reg│Feat│Pos  (scroll tabs) │
├──────────────────────────────────────┤
│ Sort: Severity ↓    [theme chip ✕]   │
├──────────────────────────────────────┤
│ ┌──────────────────────────────────┐ │
│ │ [!] Camera crashes on upload     │ │
│ │     Camera Crash · High · Neg  > │ │
│ └──────────────────────────────────┘ │
│ ┌──────────────────────────────────┐ │
│ │ [ ] Slow loading on older phones │ │
│ │     Slow Loading · Med · Neg   > │ │
│ └──────────────────────────────────┘ │
│ [...]                              │
├──────────────────────────────────────┤
│ [🏠] [⬆Import] [📋] [✨] [↗Export]   │
└──────────────────────────────────────┘
```

### 5.5 High Priority Issues

```
┌──────────────────────────────────────┐
│ ←  High priority issues               │
├──────────────────────────────────────┤
│  12 issues · 4 themes                │
│  [ Theme: Camera Crash  ✕ ]          │
├──────────────────────────────────────┤
│ ▼ Camera Crash          8  Sev 9   │
│   ┌────────────────────────────────┐ │
│   │ Summary line...              > │ │
│   │ Summary line...              > │ │
│   └────────────────────────────────┘ │
│ ▶ Login failure         5  Sev 8   │
│ ▶ Payment double charge 2  Sev 10  │
├──────────────────────────────────────┤
│      View all in Reviews             │
└──────────────────────────────────────┘
```

### 5.6 Feature Requests

```
┌──────────────────────────────────────┐
│ ←  Feature requests                   │
├──────────────────────────────────────┤
│  8 requests · 5 themes               │
├──────────────────────────────────────┤
│ ▼ Dark mode             6            │
│   "Users want reading at night..."   │
│   ┌────────────────────────────────┐ │
│   │ Review card...               > │ │
│   └────────────────────────────────┘ │
│ ▶ Widget support        3            │
│ ▶ Export to PDF         2            │
├──────────────────────────────────────┤
│      Open in Reviews                 │
└──────────────────────────────────────┘
```

### 5.7 Positive Feedback

```
┌──────────────────────────────────────┐
│ ←  Positive feedback                  │
├──────────────────────────────────────┤
│  32 positive · 6 themes              │
├──────────────────────────────────────┤
│ ▼ Great customer support   5  😊     │
│ ▶ Love the new design      8  😊     │
│ ▶ Easy onboarding          4  😊     │
├──────────────────────────────────────┤
│      Open in Reviews                 │
└──────────────────────────────────────┘
```

### 5.8 AI Insights

```
┌──────────────────────────────────────┐
│  AI insights                    ↻    │
├──────────────────────────────────────┤
│  Executive summary                   │
│  ┌──────────────────────────────────┐ │
│  │ This release saw elevated...     │ │
│  │ [2-4 paragraphs]                 │ │
│  └──────────────────────────────────┘ │
│  Sentiment overview                  │
│  Neg ████░░░░ 42%  Neu 10%  Pos 48%  │
│  Key recommendations                 │
│  ┌──────────────────────────────────┐ │
│  │ [High] Fix camera crash on upload│ │
│  │ [Med]  Investigate login timeouts│ │
│  └──────────────────────────────────┘ │
│  ┌──────────────────────────────────┐ │
│  │      Regenerate insights         │ │
│  └──────────────────────────────────┘ │
├──────────────────────────────────────┤
│ [🏠] [⬆Import] [📋] [✨] [↗Export]   │
└──────────────────────────────────────┘
```

### 5.9 Export

```
┌──────────────────────────────────────┐
│  Export                               │
├──────────────────────────────────────┤
│  Session: Jun 3, 2026 · 80 reviews   │
│  Status: Completed ✓                 │
├──────────────────────────────────────┤
│  Format                               │
│  (•) PDF  ( ) CSV  ( ) JSON          │
│  Includes dashboard summary, themes, │
│  insights, and review appendix.       │
├──────────────────────────────────────┤
│  ┌──────────────────────────────────┐ │
│  │      Export & share              │ │
│  └──────────────────────────────────┘ │
├──────────────────────────────────────┤
│ [🏠] [⬆Import] [📋] [✨] [↗Export]   │
└──────────────────────────────────────┘
```

### 5.10 Review Detail (Bottom Sheet)

```
┌──────────────────────────────────────┐
│  ───  Review detail              ✕   │
├──────────────────────────────────────┤
│  [High Priority]  Negative  Sev 9/10 │
│  Theme: Camera Crash                 │
│  Summary: Camera crashes while...    │
├──────────────────────────────────────┤
│  Original review                     │
│  "Every time I try to upload..."     │
│  Rating: ★★  ·  iOS ·  May 28        │
└──────────────────────────────────────┘
```

---

## 6. Mermaid Diagrams

### 6.1 User Flow Diagram

```mermaid
flowchart TD
    Start([App launch]) --> KeyCheck{API key set?}
    KeyCheck -->|No| Settings[Settings: enter API key]
    Settings --> Dashboard
    KeyCheck -->|Yes| Dashboard{Session exists?}
    Dashboard -->|No| EmptyDash[Dashboard empty state]
    EmptyDash --> Import
    Dashboard -->|Yes| DashView[Dashboard with metrics]
    Import --> Parse[Parse paste/CSV/JSON]
    Parse --> Valid{1-100 reviews valid?}
    Valid -->|No| Import
    Valid -->|Yes| Confirm[Confirm cost dialog]
    Confirm --> Progress[Analysis Progress]
    Progress --> Status{Outcome}
    Status -->|Completed| DashView
    Status -->|Partial| DashView
    Status -->|Failed| Import
    DashView --> Drill{User explores}
    Drill --> HighPri[High Priority Issues]
    Drill --> Feat[Feature Requests]
    Drill --> Pos[Positive Feedback]
    Drill --> RevTab[Reviews tabs]
    Drill --> Insights[AI Insights]
    HighPri --> Detail[Review detail sheet]
    Feat --> Detail
    Pos --> Detail
    RevTab --> Detail
    Insights --> Gen{Insights exist?}
    Gen -->|No| GenAPI[Generate insights]
    Gen -->|Yes| ReadInsights[Read / regenerate]
    GenAPI --> ReadInsights
    DashView --> Export[Export PDF/CSV/JSON]
    ReadInsights --> Export
    Export --> Share([System share sheet])
```

### 6.2 Navigation Graph

```mermaid
flowchart LR
    subgraph shell [Stateful shell - bottom nav]
        D[dashboard /]
        I[import]
        R[reviews]
        INS[insights]
        E[export]
    end
    subgraph stack [Stack pushes]
        P[analysisProgress]
        HP[issues/high]
        FR[issues/features]
        PF[issues/positive]
        S[settings]
        RD[reviewDetail]
    end
    D --> HP
    D --> FR
    D --> PF
    D --> R
    I --> P
    P --> D
    R --> RD
    HP --> RD
    FR --> RD
    PF --> RD
    D --> S
    I --> S
    INS --> E
    D -.->|session chip| D
```

---

## 7. Design System Notes

### 7.1 Material 3 Foundation

- **Theme:** `useMaterial3: true`; seed color from brand (recommend deep indigo `#3F51B5` or teal `#00796B` for trust/AI-adjacent feel — finalize in implementation).
- **Dynamic color:** Enabled on Android 12+ and iOS when supported (NFR-U01); semantic colors below remain fixed for data meaning.

### 7.2 Color Roles — Category

| Category | Container | On-container | Icon |
|----------|-----------|--------------|------|
| High Priority Issue | `errorContainer` | `onErrorContainer` | `Icons.report` |
| Regular Priority Issue | `tertiaryContainer` | `onTertiaryContainer` | `Icons.info_outline` |
| Feature Request | `primaryContainer` | `onPrimaryContainer` | `Icons.lightbulb_outline` |
| Positive Review | `secondaryContainer` | `onSecondaryContainer` | `Icons.thumb_up_outlined` |

Use **badge** component on tabs and cards; never encode category by hue alone (add label text).

### 7.3 Color Roles — Sentiment

| Sentiment | Accent | Chart bar |
|-----------|--------|-----------|
| Negative | `error` (toned) | Left segment |
| Neutral | `outline` | Center |
| Positive | `primary` | Right segment |

### 7.4 Color Roles — Severity Band

| Band | Range | Label color | Chip |
|------|-------|-------------|------|
| Low | 1–3 | `outline` | Outlined chip |
| Medium | 4–6 | `tertiary` | Filled tonal |
| High | 7–10 | `error` (not full background — text + border) | Filled |

Numeric severity always visible: **"9/10"** beside band label.

### 7.5 Typography Hierarchy

| Role | M3 style | Usage |
|------|----------|--------|
| Screen title | `titleLarge` | App bar |
| Section header | `titleMedium` | Top issues, chart sections |
| Card title | `titleSmall` | Review summary line |
| Body | `bodyMedium` | Original review text, insights paragraphs |
| Caption | `bodySmall` | Metadata, batch index, timestamps |
| Metric hero | `displaySmall` or `headlineMedium` | Total review count on Dashboard |

Support **text scaling** to 200%; charts provide list fallback (NFR-U02).

### 7.6 Chart Placement — Dashboard

| Chart | Library | Placement | Height |
|-------|---------|-----------|--------|
| Category distribution | fl_chart PieChart | Left column or full width on narrow | 160–200dp |
| Sentiment distribution | fl_chart BarChart | Right column or below category on <360dp | 160–200dp |

**Interaction:** Tap segment → navigate with filter; **legend** always visible (not hover-only). Animation on first load ≤ 400ms.

### 7.7 Components Catalog (Implementation Hints)

- `NavigationBar` (M3) for bottom nav — 5 destinations, labels always shown.
- `FilterChip` for theme filters.
- `ExpansionTile` or custom accordion for theme groups.
- `ModalBottomSheet` for review detail (drag handle, `isScrollControlled`).
- `SnackBar` for completion nudges; not for errors (use inline cards).

### 7.8 Iconography

- Consistent outlined style (Material Symbols).
- Processing: `progress_activity` or circular indicator — no custom Lottie in v1.

---

## 8. Responsive & Platform

### 8.1 Phone Portrait (Primary)

- Single column layout; charts stack vertically under 360dp width.
- Bottom nav always visible on primary tabs.
- Maximum content width for readability on text-heavy Insights: full bleed with 16dp horizontal padding.

### 8.2 Phone Landscape

- Bottom nav moves to **NavigationRail** on left (optional v1); minimum: keep bottom nav, reduce chart height.
- Analysis Progress: progress ring centered, actions in row.

### 8.3 Tablet (Brief)

- Width ≥ 600dp: two-column Dashboard (metrics + charts left, lists right).
- Reviews: master-detail — list left 40%, detail right 60% instead of bottom sheet.
- Bottom nav → **NavigationRail** with same 5 destinations.
- Export PDF preview can show side-by-side thumbnail.

### 8.4 Platform Conventions

| Platform | Pattern |
|----------|---------|
| iOS | Cupertino page transition for pushed routes; share sheet via `share_plus` |
| Android | Predictive back enabled; Material ripple |
| Both | `file_picker` native; secure storage for API key |

---

## 9. Error & Edge Cases UX

### 9.1 API & Network

| Scenario | User-visible treatment |
|----------|------------------------|
| No network on Analyze | Blocking dialog before navigate; **"Connect to the internet to classify reviews."** |
| Network drop mid-run | Progress pauses; banner **"Connection lost — will retry when online"**; auto-resume |
| 401 Unauthorized | Inline on Progress + Insights; CTA **Open Settings** |
| 429 Rate limit | Countdown card; no panic language |
| 5xx / timeout | Per-review fail after retries; appear in failed list |
| Insufficient quota | Dialog with link text to OpenAI billing (external browser) |

### 9.2 Partial Batch

- Session status `partialFailure`; Dashboard badge with count.
- **Retry failed** on Progress and Dashboard banner destination.
- Insights generation allowed when ≥90% complete (implementation threshold); if stale, show **"Insights may be incomplete — 3 reviews failed."**

### 9.3 No Reviews / Empty Session

| Location | Copy direction |
|----------|----------------|
| Dashboard | Import CTA (see §4.1) |
| Reviews | Redirect emotion to Import |
| Grouped screens | Positive empty states per category |
| Export | Disabled + **"Run an analysis to export results."** |
| Insights | **"Classify reviews first, then generate insights."** |

### 9.4 Invalid CSV / JSON

| Error | Display |
|-------|---------|
| Missing `review_text` column | **"Column 'review_text' not found. Check your header row."** |
| Row parse error | **"Row 14: empty review text"** |
| Invalid JSON schema | **"Expected an array of reviews with a 'text' field."** |
| UTF-8 issues | **"File encoding not supported. Save as UTF-8 CSV."** |

Never show stack traces. Offer **"Download sample template"** (v1.1 asset; v1 docs link in help text).

### 9.5 Import Limits

- `<1` review: **"Add at least one review to continue."**
- `>100` reviews: hard block with count math **"Remove {n} reviews"**

### 9.6 Data Destruction

- Delete session: swipe in picker + confirm **"Delete this analysis permanently?"**
- Clear all data: Settings → type **DELETE** confirm (FR settings).

### 9.7 Export Failures

- PDF OOM: **"Export too large. Try CSV or reduce appendix in settings."** (v1.1)
- Permission denied (storage): Platform-specific settings deep link text.

### 9.8 PII & Trust

- First Analyze: one-time checkbox acknowledgment (NFR-S02).
- API key never in export files (NFR-S01).

---

## 10. Alignment Checklist

Mapping PRD user stories to sections in this document.

| User Story | PRD Section | Covered in UX Doc |
|------------|-------------|-------------------|
| US-SET-01 API key | 6.1 | §3 Settings route, §4.10, §9.1 401 |
| US-SET-02 Model selection | 6.1 | §4.10 Settings |
| US-DSH-01 Session summary | 6.2 | §4.1, §5.1, §7.6 charts |
| US-DSH-02 Switch sessions | 6.2 | §3.5 session chip, §4.1 |
| US-IMP-01 Paste | 6.3 | §4.2, §5.2, §11 OQ-02 |
| US-IMP-02 CSV | 6.3 | §4.2, §9.4 |
| US-IMP-03 JSON | 6.3 | §4.2, §9.4 |
| US-IMP-04 Start analysis | 6.3 | §4.2, §2.1, §6.1 flow |
| US-PRG-01 Batch progress | 6.4 | §4.3, §5.3, §9.1–9.2 |
| US-REV-01 Tabbed reviews | 6.5 | §4.4, §5.4 |
| US-HPI-01 Grouped high priority | 6.6 | §4.5, §5.5 |
| US-FTR-01 Feature groups | 6.7 | §4.6, §5.6 |
| US-POS-01 Positive groups | 6.8 | §4.7, §5.7 |
| US-INS-01 AI insights | 6.9 | §4.8, §5.8 |
| US-EXP-01 Export | 6.10 | §4.9, §5.9, §9.7 |

### Functional Requirements Trace (Selected)

| FR | UX coverage |
|----|-------------|
| FR-001 GoRouter | §3.1 route table |
| FR-003 Bottom nav | §3.2, §5 wireframes |
| FR-010–015 Import | §4.2, §9.4–9.5 |
| FR-040–043 Dashboard | §4.1, §7.6 |
| FR-050–052 Reviews UI | §4.4, §7.2–7.4 |
| FR-060–062 Export | §4.9 |
| FR-080–082 Errors | §9 |

---

## 11. UX Decisions on Open Questions

Decisions below unblock Prompt #3/#4; architecture may override with ADR if technical constraint requires.

| PRD ID | Decision | Rationale |
|--------|----------|-----------|
| OQ-02 Paste delimiter | Default **double newline**; advanced in Settings: `---`, numbered list | Balances simplicity and power users |
| OQ-06 Severity mismatch | Show subtle **info icon** hint on High Priority group header only | Avoids noise on every card |
| OQ-08 Session naming | Auto: `{date} · {count} reviews`; optional `appName` from JSON import in chip | No extra user step in v1 |
| OQ-09 Regenerate insights | **Overwrite** single insights record; confirm dialog | Simplicity for v1 |
| OQ-12 Cancel analysis | **Save partial** completed classifications | Matches US-PRG-01 #4 and user trust |

---

## Document Approval

| Role | Name | Date | Notes |
|------|------|------|-------|
| Design Lead | | | Wireframes ready for hi-fi optional |
| Product Manager | | | Traceability in §10 |
| Engineering Lead | | | Handoff to Architecture #3 |

---

*End of UX Flow & Wireframes v1.0*
