/// All user-facing copy. Widget code never contains string literals.
library;

/// The only currency. It is not a setting and never comes from the locale.
const String kCurrencySymbol = 'RM';

/// `RM ` in front of an amount field.
const String kCurrencyPrefix = '$kCurrencySymbol ';

abstract final class AppStrings {
  static const String appTitle = 'Expenses';

  /// An amount with the currency in front, no space: `RM12.50`.
  static String withCurrency(String amount) => '$kCurrencySymbol$amount';

  // Root shell
  static const String tabLedger = 'Ledger';
  static const String tabAnalysis = 'Analysis';
  static const String addExpense = 'Add expense';

  // Shared actions
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String done = 'Done';
  static const String delete = 'Delete';
  static const String ok = 'OK';
  static const String dismiss = 'Dismiss';
  static const String previous = 'Previous';
  static const String next = 'Next';

  // Dates
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String chooseDate = 'Choose date';
  static const String chooseTime = 'Choose time';
  static const String chooseMonth = 'Choose month';

  /// Indexed by ISO weekday - 1 (Monday first).
  static const List<String> weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// A week of the month on the total card's bars: `W1` is days 1–7.
  static String weekOfMonth(int week) => 'W$week';

  // Ledger
  static const String spentThisMonth = 'Spent this month';
  static const String foldTotalCard = 'Show total only';
  static const String openTotalCard = 'Show details';
  static String spentIn(String month) => 'Spent in $month';
  static const String todayBadge = 'TODAY';
  static const String allCategories = 'All categories';
  static const String clearCategoryFilter = 'Show all categories';
  static const String thisMonth = 'This Month';
  static String timeAndDetail(String time, String detail) => '$time · $detail';
  static const String noExpensesThisMonth = 'No expenses this month';
  static const String exportNudgeNever = 'Back up your data — no export yet';
  static String exportNudge(int days) =>
      'Back up your data — last export was $days '
      '${days == 1 ? 'day' : 'days'} ago';
  static const String deleted = 'Deleted';
  static const String undo = 'Undo';
  static const String again = 'Again';

  // Reading a screenshot
  static const String scanScreenshot = 'Read a screenshot';
  static const String scanReading = 'Reading…';
  static const String scanNoAmount = 'No amount found';
  static const String scanNoPicture = 'No picture on the clipboard';
  static const String search = 'Search';
  static const String searchHint = 'Note, category or amount';
  static const String searchPrompt =
      'Search every month by note, category or amount.';
  static const String noSearchResults = 'No expenses match';
  static String searchResultCount(int count, String total) =>
      '${count == 1 ? '1 expense' : '$count expenses'} · $total';
  static const String recurringTooltip = 'Fixed monthly expense';

  // Add expense sheet
  static const String newExpense = 'New Expense';
  static const String editExpense = 'Edit Expense';
  static const String saveAndAdd = 'Save & Add';
  static const String notePlaceholder = 'Add a note';
  static const String newCategoryCell = 'New';
  static const String closeSheet = 'Close';
  static const String backspace = 'Delete digit';
  static const String keyPlus = '+';
  static const String keyMinus = '−';
  static const String keyDecimal = '.';
  static const String keyPlusMinus = '$keyPlus/$keyMinus';
  static String expressionResult(String amount) => '= $amount';
  static const String duplicateTitle = 'Save it again?';
  static const String duplicateMessage =
      'You saved one with the same amount, category and note a few minutes '
      'ago.';
  static const String saveAgain = 'Save Again';
  static const String saved = 'Saved';

  // Analysis
  static const String spentStat = 'Spent';
  static const String perDayStat = 'Per day';
  static const String trendWeeksTitle = 'Last 6 weeks';
  static const String trendMonthsTitle = 'Last 6 months';
  static String trendYearTitle(int year) => '$year by month';

  /// The summary line's comparison: `Food: 12% more than last month`.
  static String insightMore(String category, int percent, String period) =>
      '$category: $percent% more than last $period';
  static String insightLess(String category, int percent, String period) =>
      '$category: $percent% less than last $period';

  /// `Travel: new this month, RM45.00`
  static String insightNew(String category, String amount, String period) =>
      '$category: new this $period, $amount';

  /// `Food: same as last month`
  static String insightSame(String category, String period) =>
      '$category: same as last $period';

  // A category card's change sticker.
  static const String changeNew = 'New';
  static String changeUp(String figure) => '\u{25B2}$figure';
  static String changeDown(String figure) => '\u{25BC}$figure';
  static String changeSame(String figure) => '= $figure';
  static String changeAbout(String figure) => '\u{2248} $figure';
  static String changePercent(int percent) => '$percent%';

  /// What a picture's stickers are compared with: `vs October 2026`.
  static String changeVs(String period) => 'vs $period';

  // Analysis as a picture, and the report as one.
  static const String shareAsPicture = 'Share as picture';
  static const String hideAmounts = 'Hide amounts';
  static const String share = 'Share';
  static const String shareReport = 'Share report';
  static const String expensesStat = 'Expenses';
  static const String posterFileName = 'expenses-analysis';
  static const String reportFileName = 'expenses-report';

  /// The foot of a picture: `Printed 6 Nov 2026`.
  static String printedOn(String date) => 'Printed $date';

  /// A legend chip on the total card: `70%` beside the category's name, or
  /// `<1%` for a share that rounds to nothing.
  static String shareOfMonth(int percent) => percent < 1 ? '<1%' : '$percent%';

  /// With nothing to compare: `Food: RM100.18, 85% of spending`
  static String insightShare(String category, String amount, int percent) =>
      '$category: $amount, $percent% of spending';

  /// `At this pace, about RM2,840.00 by month end`
  static String insightProjection(String amount) =>
      'At this pace, about $amount by month end';

  /// `Biggest day: 24 Sep, RM72.58`
  static String insightBiggestDay(String day, String amount) =>
      'Biggest day: $day, $amount';
  static const String insightWeek = 'week';

  static const String insightMonth = 'month';
  static const String insightYear = 'year';

  // The report sheet. `{}` marks where a figure goes, in order.
  static const String report = 'Report';

  /// The sheet's subtitle: the period, and how many categories the filter
  /// keeps when it is on.
  static String reportPeriod(String period, int categories) =>
      switch (categories) {
        0 => period,
        1 => '$period · 1 category',
        _ => '$period · $categories categories',
      };

  /// The small mark over Claude's words.
  static const String reportClaude = 'Claude';
  static String reportClaudeReading(int count) =>
      'Claude is reading ${count == 1 ? '1 expense' : '$count expenses'}'
      '\u{2026}';
  static const String reportClaudeFailed =
      "Claude didn't answer. Tap to try again.";

  /// Under the total: `vs last month's RM1,449.85`.
  static String reportVsLast(String word, String amount) =>
      "vs last $word's $amount";

  /// The row under the biggest categories: `5 others`.
  static String reportOthers(int count) => '$count others';
  static const String periodWeek = 'Week';
  static const String periodMonth = 'Month';
  static const String periodYear = 'Year';
  static const String periodAll = 'All';
  static const String allTime = 'All time';
  static const String filter = 'Filter';
  static const String filterCategories = 'Filter Categories';
  static const String filterHint =
      'Show only these categories in the chart and list.';
  static const String clearFilter = 'Clear';
  static const String otherSlice = 'Other';
  static const String noExpensesInPeriod = 'No expenses in this period';
  static String expenseCount(int count) =>
      count == 1 ? '1 expense' : '$count expenses';

  // Categories
  static const String manageCategories = 'Manage Categories';
  static const String newCategoryTitle = 'New Category';
  static const String editCategoryTitle = 'Edit Category';
  static const String categoryNamePlaceholder = 'Category name';
  static const String iconLabel = 'Icon';
  static const String colourLabel = 'Colour';
  static const String archive = 'Archive';
  static const String restore = 'Restore';
  static String archivedSection(int count) => 'Archived ($count)';
  static const String deleteCategory = 'Delete Category';
  static const String deleteCategoryTitle = 'Delete this category?';
  static const String categoryInUseFootnote =
      'This category is used by expenses or fixed monthly expenses, so it can '
      'be archived but not deleted.';
  static const String categoriesFootnote =
      'Drag to reorder. Swipe left to archive. Archived categories keep their '
      'expenses but are hidden when adding new ones.';

  // Fixed monthly expenses
  static const String fixedMonthlyExpenses = 'Fixed Monthly Expenses';
  static const String newFixedExpense = 'New Fixed Expense';
  static const String editFixedExpense = 'Edit Fixed Expense';
  static const String noFixedExpenses = 'No fixed monthly expenses';
  static const String addFixedExpense = 'Add Fixed Expense';
  static const String setAsFixedExpense = 'Set as Fixed Expense';
  static const String savedAsFixedExpense = 'Saved as fixed expense';
  static String everyMonthOn(int day) => 'Monthly on the ${_ordinal(day)}';
  static String categoryAndSchedule(String category, String schedule) =>
      '$category · $schedule';
  static const String paused = 'Paused';
  static const String amountLabel = 'Amount';
  static const String categoryLabel = 'Category';
  static const String noteLabel = 'Note';
  static const String dayOfMonthLabel = 'Day of month';
  static const String startMonthLabel = 'Starts';
  static const String endMonthLabel = 'Ends';
  static const String never = 'Never';
  static const String activeLabel = 'Active';
  static const String chooseCategory = 'Choose';
  static const String recurringEditFootnote =
      'Changes apply to future months only. Expenses already added are not '
      'changed. A day past the end of a month uses that month\'s last day.';
  static const String deleteFixedExpense = 'Delete Fixed Expense';
  static const String deleteRuleTitle = 'Delete this fixed expense?';
  static const String deleteRuleMessage =
      'Expenses it already added stay in the ledger.';
  static String hideNoteTitle(String note) =>
      'Remove “$note” from suggestions?';
  static const String hideNote = 'Remove';

  // Settings
  static const String settingsTitle = 'Settings';
  static const String sectionData = 'Data';
  static const String sectionPreferences = 'Preferences';
  static const String sectionBackup = 'Backup';
  static const String sectionClaude = 'Claude';
  static const String sectionAbout = 'About';
  static const String firstDayOfWeek = 'First day of week';
  static const String appearance = 'Appearance';
  static const String appearanceSystem = 'System';
  static const String appearanceLight = 'Light';
  static const String appearanceDark = 'Dark';
  static const String claudeKey = 'Claude API key';
  static const String claudeKeyNotSet = 'Not set';

  /// The key's last four characters, the rest hidden.
  static String claudeKeyEnding(String key) =>
      '\u{2022}\u{2022}\u{2022}\u{2022}'
      '${key.length > 4 ? key.substring(key.length - 4) : ''}';
  static const String claudeFooter =
      'With a key, Claude reads each screenshot you scan and the expenses of '
      'each report you open, notes included. Without one, screenshots are '
      'read on the phone only.';
  static const String claudeKeyMessage =
      "Kept in this phone's keychain, never in a backup.";
  static const String claudeKeyPlaceholder = 'sk-ant-\u{2026}';
  static const String claudeKeyReplace = 'Replace key';
  static const String claudeKeyRemove = 'Remove key';
  static const String exportCsv = 'Export CSV';
  static const String exportBackup = 'Export Backup';
  static const String importBackup = 'Import Backup';
  static String lastExport(String date) => 'Last export: $date';
  static const String lastExportNever = 'Last export: never';
  static const String version = 'Version';
  static const String build = 'Build';

  // Backup
  static const String importTitle = 'Import backup';
  static String importSummary(
    int categories,
    int rules,
    int expenses,
    int groups,
  ) =>
      'This file has ${_count(categories, 'category', 'categories')}, '
      '${_count(rules, 'fixed monthly expense', 'fixed monthly expenses')}, '
      '${_count(expenses, 'expense', 'expenses')} '
      'and ${_count(groups, 'group', 'groups')}. Merge adds the ones '
      'that are not here yet. Replace deletes everything here first.';
  static const String importMerge = 'Merge';
  static const String importReplace = 'Replace';
  static String importDone(int expenses) =>
      'Import complete: $expenses ${expenses == 1 ? 'expense' : 'expenses'}';
  static const String importFailedTitle = 'Import failed';
  static const String importInvalidFile = 'This file is not a valid backup.';
  static String importUnsupportedVersion(Object? version) =>
      'This backup is version $version, which this app cannot read.';
  static const String importNothingChanged = 'Nothing was changed.';
  static String importFailure(String reason) => '$reason $importNothingChanged';
  static const String exportFailedTitle = 'Export failed';
  static const String exported = 'Exported';

  // Cloud backup
  static const String cloudBackup = 'Cloud Backup';
  static const String cloudBackupOff = 'Off';
  static const String cloudBackupOn = 'On';
  static const String cloudBackupNotSetUp = 'Not set up on this phone';
  static const String cloudTokenMessage =
      'Type the backup token shown on the laptop.';
  static const String cloudTokenPlaceholder = 'Token';
  static const String backUpNow = 'Back Up Now';
  static const String restoreFromCloud = 'Restore from Cloud';
  static const String cloudTurnOn = 'Turn On';
  static const String cloudTurnOff = 'Turn Off';
  static String cloudCopy(String day, int expenses) =>
      '$day — ${_count(expenses, 'expense', 'expenses')}';
  static const String cloudCopiesLag =
      'A backup can take a minute to show here.';
  static const String cloudNoCopies = 'No backups in the cloud yet.';
  static const String backedUp = 'Backed up';
  static const String nothingToBackUp = 'No expenses to back up yet.';
  static const String cloudFailedTitle = 'Cloud backup failed';
  static const String cloudWrongToken = 'Wrong token.';
  static const String cloudNoConnection = 'No connection.';
  static const String cloudNoAnswer = "The cloud didn't answer.";

  // Split groups
  static const String books = 'Books';
  static const String myLedger = 'My ledger';
  static const String myLedgerDetail = 'Every day';
  static const String newGroup = 'New group';
  static String groupDetail(int people, String total) =>
      '${_count(people, 'person', 'people')} · $total';
  static String groupSpent(String? days, int people, String total) =>
      '${days == null ? '' : '$days · '}'
      '${_count(people, 'person', 'people')} · $total spent';
  static const String groupNamePlaceholder = 'Trip or meal';
  static const String people = 'People';
  static const String addName = 'Add a name';
  static const String fromEarlierGroups = 'From earlier groups';
  static const String create = 'Create';
  static const String you = 'You';
  static const String youInLine = 'you';
  static String youChip(String name) => '$name (you)';

  /// Jack's name in his first group, until he renames himself.
  static const String meDefaultName = 'Me';
  static const String yourName = 'Your name';
  static const String yourNameMessage = 'Friends see it on the shared picture.';
  static const String paidBy = 'Paid by';
  static const String splitBetween = 'Split between';
  static String shareEach(String amount) => '$amount each';
  static String shareFor(String amount, String name) => '$amount for $name';
  static String shareEachBut(String each, String name, String amount) =>
      '$each each, $name $amount';
  static String shareRange(String low, String high) => '$low–$high each';
  static const String pickSomeone = 'Pick someone';
  static const String settleUp = 'Settle up';
  static const String allSquare = 'All square';
  static const String pays = 'pays';
  static String paysWhom(String name) => 'pays $name';
  static const String paysYou = 'pays you';

  /// Under `You`: `pay Ali`.
  static String payWhom(String name) => 'pay $name';
  static const String everyone = 'everyone';
  static String entryDetail(String payer, String sharers) =>
      '$payer paid · $sharers';
  static String sharerCount(int count) => _count(count, 'person', 'people');
  static String splitFooter(int expenses) =>
      'Split equally · ${_count(expenses, 'expense', 'expenses')}';
  static const String settleFileName = 'settle-up';
  static const String noGroupExpenses = 'No expenses in this group yet';
  static const String groupMenu = 'Group menu';
  static const String renameGroup = 'Rename group';
  static const String renamePerson = 'Rename';
  static const String addPerson = 'Add';
  static const String removePerson = 'Remove';
  static String cannotRemoveTitle(String name) => '$name stays';
  static const String cannotRemoveMessage =
      'They are on an expense in this group.';
  static String deleteGroupTitle(String name) => 'Delete $name?';
  static const String deleteGroupMessage =
      'Its expenses and people go too. This cannot be undone.';
  static const String deleteGroup = 'Delete group';

  // Double-tap setup guide
  static const String guideAskTitle = 'Log with a double-tap';
  static const String guideAskMessage =
      'Double-tap the back of your iPhone on a receipt or order screen and '
      'the app fills in the expense. See how to set it up?';
  static const String guideNotNow = 'Not now';
  static const String guideShowMe = 'Show me';
  static const String guideLaterTitle = "It's in Settings";
  static const String guideLaterMessage =
      'Find the setup guide any time in Settings › Double-tap setup.';
  static const String guideSettingsRow = 'Double-tap setup';
  static const String guideBack = 'Back';
  static const String guideCopy = 'Copy';
  static const String guideCopied = 'Copied';
  static const String guideNewTitle = 'New shortcut';
  // The guide's lines mark the names to look for on the phone **like
  // this**; the page sets them in bold.
  static const String guideNewBody =
      'Open the **Shortcuts** app and tap **+** to make a new shortcut.';
  static const String guideActionsTitle = 'Add three actions';

  /// Page 2's numbered steps; the link to copy sits under the second.
  static const List<String> guideActionsSteps = [
    'Add **Take Screenshot**, **Copy to Clipboard** and **Open URLs**, in '
        'that order.',
    'Paste this link into **Open URLs**:',
    'Name the shortcut **Scan expense** and tap **Done**.',
  ];
  static const String guideBackTapTitle = 'Find Back Tap';
  static const String guideBackTapBody =
      'In Settings, go to **Accessibility › Touch › Back Tap**.';
  static const String guideDoubleTitle = 'Pick Double Tap';
  static const String guideDoubleBody =
      'Tap **Double Tap**, the quickest, and choose **Scan expense**.';
  static const String guideTryTitle = 'Allow paste, then try it';
  static const String guideTryBody =
      'In **Settings › Expenses**, set **Paste from Other Apps** to '
      "**Allow**, so it doesn't ask each time. Then double-tap the back of "
      'your phone on a receipt or order screen.';

  /// Words inside the guide's drawn phone screens: the iPhone's own names
  /// for the screens, rows and actions, so they match what Jack's reader
  /// sees on the phone.
  static const String guideShotShortcuts = 'Shortcuts';
  static const String guideShotName = 'Scan expense';
  static const String guideShotScreenshot = 'Take Screenshot';
  static const String guideShotClipboard = 'Copy to Clipboard';
  static const String guideShotOpenUrls = 'Open URLs';
  static const String guideShotAccessibility = 'Accessibility';
  static const String guideShotTouch = 'Touch';
  static const String guideShotBackTap = 'Back Tap';
  static const String guideShotDouble = 'Double Tap';
  static const String guideShotTriple = 'Triple Tap';
  static const String guideShotRecommended = 'Recommended';
  static const String guideShotPaste = 'Paste from Other Apps';
  static const String guideShotAllow = 'Allow';
}

String _count(int n, String one, String many) => '$n ${n == 1 ? one : many}';

String _ordinal(int n) {
  final lastTwo = n % 100;
  if (lastTwo >= 11 && lastTwo <= 13) return '${n}th';
  return switch (n % 10) {
    1 => '${n}st',
    2 => '${n}nd',
    3 => '${n}rd',
    _ => '${n}th',
  };
}
