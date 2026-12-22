import 'date_utils.dart';
import 'money.dart';

/// One line of text read from a picture, with where it sits (pixels, top
/// down).
typedef ReadLine = ({String text, double top, double bottom, double left});

/// What a receipt screenshot gave: any of it may be missing.
///
/// [labels] are the page's printed words (`order details`, `item
/// subtotal`), which tell one kind of receipt page from another.
typedef ReceiptReading = ({
  int? amountMinor,
  String? shop,
  DateTime? date,
  ClockTime? time,
  bool delivery,
  Set<String> labels,
});

// `RM14.60`, `RM 1,234.50`, `-RM7.00`; the minus marks a discount.
final RegExp _money = RegExp(
  r'(-\s*)?RM\s?(\d{1,3}(?:,\d{3})+(?:\.\d{1,2})?|\d+(?:\.\d{1,2})?)',
  caseSensitive: false,
);

// Labels of the amount actually paid. `Subtotal` is not one: `\btotal`
// needs a word break before `total`.
final RegExp _totalLabel = RegExp(
  r'\b(total|grand total|amount paid|you paid|total paid|jumlah|'
  r'amount|payment amount|total amount)\b',
  caseSensitive: false,
);

// Labels whose next line is the shop.
final RegExp _shopLabel = RegExp(
  r'^(take from|from|merchant|merchant name|store|shop|restaurant|'
  r'paid to|pay to|transfer to|receiver|recipient|recipient name|'
  r'beneficiary name)\s*:?\s*$',
  caseSensitive: false,
);

// The same labels with the shop after them on one line: `Merchant: Kedai`.
final RegExp _shopInline = RegExp(
  r'^(merchant|merchant name|paid to|pay to|transfer to|receiver|recipient|'
  r'recipient name|beneficiary name|store|shop|restaurant)\s*:\s*(.+)$',
  caseSensitive: false,
);

// A delivery order: its fee line, or the `Deliver to` address heading.
final RegExp _delivery = RegExp(
  r'\b(delivery fee|deliver to)\b',
  caseSensitive: false,
);

/// An amount set this many times taller than the page's usual text is the
/// big figure payment screens print what you paid in.
const double _bigAmount = 1.4;

const List<String> _months = [
  'jan',
  'feb',
  'mar',
  'apr',
  'may',
  'jun',
  'jul',
  'aug',
  'sep',
  'oct',
  'nov',
  'dec',
];

// `24 Oct 2026`, `24 October 2026`
final RegExp _dayMonthYear = RegExp(
  r'\b(\d{1,2})\s+([A-Za-z]{3,9})\.?,?\s+(\d{4})\b',
);
// `Oct 24, 2026`
final RegExp _monthDayYear = RegExp(
  r'\b([A-Za-z]{3,9})\.?\s+(\d{1,2}),?\s+(\d{4})\b',
);
// `24/10/2026`, `24-10-2026` (day first, as in Malaysia)
final RegExp _numericDate = RegExp(r'\b(\d{1,2})[/-](\d{1,2})[/-](\d{4})\b');
// `2026-10-24`
final RegExp _isoDate = RegExp(r'\b(\d{4})-(\d{2})-(\d{2})\b');

// `13:05`, `14:50:38`, `1:05 PM`; not the offset in `GMT+08:00`.
final RegExp _time = RegExp(
  r'(?<![\d:+])(\d{1,2}):\s?(\d{2})(?::\d{2})?(?!\d)(?:\s*([ap])\.?m\b)?',
  caseSensitive: false,
);

// The label of when it was paid or ordered: `Time`, `Order Time`,
// `Date & Time`. A `Delivery time` is not one.
final RegExp _timeLabel = RegExp(
  r'^((order|transaction|payment|paid)\s+|date\s*(&|/|and)\s*)?time'
  r'\s*(:|\d|$)',
  caseSensitive: false,
);

// A row about when the order comes, not when it was made.
final RegExp _arrival = RegExp(
  r'\b(deliver\w*|arriv\w*|estimated|eta)\b',
  caseSensitive: false,
);

/// Reads a payment or order screenshot's [lines]: the amount paid, the shop,
/// the date and time, and whether it was a delivery (it has a delivery fee).
///
/// The amount is the one beside a total label (the lowest such, since a
/// final total sits under subtotals). Without a label, it is the topmost
/// big amount standing alone on its line, as payment screens print what you
/// paid large near the top (an ad's big figure comes lower). Failing both,
/// the lowest amount that is not a discount, as order screens put what you
/// paid last.
/// The shop is the line under (or after) a label such as `Take from` or
/// `Paid to`.
/// The time is the one printed with the date or a time label, so never the
/// phone's own clock at the top or a delivery estimate.
ReceiptReading parseReceipt(List<ReadLine> lines) {
  final sorted = [...lines]..sort((a, b) => a.top.compareTo(b.top));
  final when = _when(sorted);
  return (
    amountMinor: _amount(sorted),
    shop: _shop(sorted),
    date: when.date,
    time: when.time,
    delivery: sorted.any((line) => _delivery.hasMatch(line.text)),
    labels: _labels(sorted),
  );
}

/// The page's printed labels, leaving out the shop, which changes from one
/// receipt to the next.
Set<String> _labels(List<ReadLine> lines) {
  final shop = _shop(lines);
  final shopLabel = shop == null ? null : _label(shop);
  return {
    for (final line in lines)
      if (_label(line.text) case final label? when label != shopLabel) label,
  };
}

/// The most words a line can have and still be a label, not a sentence.
const int _labelMaxWords = 5;

/// [text] as a label (lower case, letters only, brackets dropped since they
/// hold counts: `Item Subtotal (1 item)` -> `item subtotal`), or null for
/// amounts, dates and long lines.
String? _label(String text) {
  if (_money.hasMatch(text) || _dateIn(text) != null) return null;
  final words = text
      .toLowerCase()
      .replaceAll(RegExp(r'\([^)]*\)'), ' ')
      .replaceAll(RegExp('[^a-z]+'), ' ')
      .trim()
      .split(' ')
      .where((word) => word.length > 1)
      .toList();
  if (words.isEmpty || words.length > _labelMaxWords) return null;
  return words.join(' ');
}

int? _amount(List<ReadLine> lines) {
  final usual = _usualHeight(lines);
  int? labelled;
  int? lowest;
  int? big;
  for (final line in lines) {
    final own = _paid(line.text);
    if (own != null) lowest = own;
    // A big figure may carry a minus: e-wallets print a payment as money
    // going out (`-RM31.86`). Only discounts in normal-sized text are
    // left out.
    if (big == null &&
        _alone(line.text) &&
        line.bottom - line.top >= usual * _bigAmount) {
      big = _anyAmount(line.text);
    }
    if (!_totalLabel.hasMatch(line.text)) continue;
    // The amount is on the label's line, or on the same row to its right.
    final beside = own ?? _rowAmount(lines, line);
    if (beside != null) labelled = beside;
  }
  return labelled ?? big ?? lowest;
}

/// The median line height: the page's usual text size.
double _usualHeight(List<ReadLine> lines) {
  if (lines.isEmpty) return 0;
  final heights = [for (final line in lines) line.bottom - line.top]..sort();
  return heights[heights.length ~/ 2];
}

/// Whether [text] is nothing but an amount (`RM 12.40`).
bool _alone(String text) => text.replaceAll(_money, '').trim().isEmpty;

/// An amount paid in [text]: the last one that is not a discount.
int? _paid(String text) {
  int? found;
  for (final match in _money.allMatches(text)) {
    if (match.group(1) != null) continue;
    final minor = parseToMinor(match.group(2)!);
    if (minor > 0) found = minor;
  }
  return found;
}

/// The amount in [text], minus sign or not; null for none or zero.
int? _anyAmount(String text) {
  final match = _money.firstMatch(text);
  if (match == null) return null;
  final minor = parseToMinor(match.group(2)!);
  return minor > 0 ? minor : null;
}

int? _rowAmount(List<ReadLine> lines, ReadLine label) {
  int? found;
  for (final line in _rightOf(lines, label)) {
    found = _paid(line.text) ?? found;
  }
  return found;
}

/// The lines on [label]'s row, to its right: a value laid out beside its
/// label (`Merchant      Kedai Runcit`).
Iterable<ReadLine> _rightOf(List<ReadLine> lines, ReadLine label) =>
    _rowOf(lines, label).where((line) => line.left > label.left);

/// The other lines on [label]'s row, on either side.
Iterable<ReadLine> _rowOf(List<ReadLine> lines, ReadLine label) {
  final middle = (label.top + label.bottom) / 2;
  final reach = (label.bottom - label.top) / 2;
  return lines.where(
    (line) =>
        !identical(line, label) &&
        ((line.top + line.bottom) / 2 - middle).abs() <= reach,
  );
}

String? _shop(List<ReadLine> lines) {
  for (final line in lines) {
    final text = line.text.trim();
    final inline = _shopInline.firstMatch(text);
    if (inline != null) return _shopName(inline.group(2)!);
    if (!_shopLabel.hasMatch(text)) continue;
    // Beside the label first, else the first line under it.
    final beside = _rightOf(lines, line).map((l) => l.text.trim());
    final below = lines
        .where((l) => l.top >= line.bottom - 1)
        .map((l) => l.text.trim());
    for (final name in [...beside, ...below]) {
      if (name.isNotEmpty && !_money.hasMatch(name)) return _shopName(name);
    }
  }
  // No label: a short `Name - Branch` line, as food apps print the shop.
  for (final line in lines) {
    final text = line.text.trim();
    if (_branchShop.hasMatch(text) &&
        !_clock.hasMatch(text) &&
        !_money.hasMatch(text) &&
        _digit.allMatches(text).length < _phoneDigits &&
        text.split(_spaceRun).length <= _branchShopMaxWords) {
      return _shopName(text);
    }
  }
  return null;
}

/// [text] without the arrow a tappable shop line ends in, which is read as
/// `>` (`Kedai Ali - Puchong >`).
String _shopName(String text) => text.replaceFirst(_trailingArrow, '').trim();

final RegExp _trailingArrow = RegExp(r'\s*[>›»〉]+\s*$');

// `Kedai Ayam - Puchong`: letters on both sides of a spaced dash.
final RegExp _branchShop = RegExp(r'[A-Za-z].*\s[-–]\s.*[A-Za-z]');

// `11:55 AM - 12:10 PM`, a delivery time, is not a shop.
final RegExp _clock = RegExp(r'\d{1,2}:\d{2}');

final RegExp _spaceRun = RegExp(r'\s+');

final RegExp _digit = RegExp(r'\d');

/// A line with this many digits holds a phone number: the customer's
/// `Ali Ahmad - (+60) 12-345 6789`, not a shop.
const int _phoneDigits = 7;

/// The most words (the dash counted) a `Name - Branch` shop line has; a
/// longer line is a sentence.
const int _branchShopMaxWords = 8;

/// When it was paid or ordered: the row of a time label first, then the
/// topmost date with the time on its row. A delivery's date is the last
/// resort, without its time.
({DateTime? date, ClockTime? time}) _when(List<ReadLine> lines) {
  DateTime? date;
  DateTime? deliveryDate;
  ClockTime? dateTime;
  for (final line in lines) {
    final own = _dateIn(line.text);
    if (own == null) continue;
    final row = [line, ..._rowOf(lines, line)];
    if (row.any((part) => _arrival.hasMatch(part.text))) {
      deliveryDate ??= own;
    } else {
      date = own;
      dateTime = _firstIn(row, _timeIn);
      break;
    }
  }
  for (final line in lines) {
    if (!_timeLabel.hasMatch(line.text.trim())) continue;
    final row = [line, ..._rightOf(lines, line)];
    final time = _firstIn(row, _timeIn);
    if (time == null) continue;
    return (date: _firstIn(row, _dateIn) ?? date ?? deliveryDate, time: time);
  }
  return (date: date ?? deliveryDate, time: dateTime);
}

T? _firstIn<T extends Object>(List<ReadLine> lines, T? Function(String) read) =>
    lines.map((line) => read(line.text)).nonNulls.firstOrNull;

/// The one time in [text]; two are a range, such as a delivery slot.
ClockTime? _timeIn(String text) {
  final matches = _time.allMatches(text).toList();
  if (matches.length != 1) return null;
  final match = matches.single;
  var hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2)!);
  final half = match.group(3)?.toLowerCase();
  if (half != null) {
    if (hour < 1 || hour > 12) return null;
    hour = hour % 12 + (half == 'p' ? 12 : 0);
  }
  return hour > 23 || minute > 59 ? null : (hour: hour, minute: minute);
}

/// The day and time [reading] gives an expense saved at [now]: today when it
/// has no date or a future one, and a null time (use the current one) when it
/// has none or that would still be to come.
({DateTime date, ClockTime? time}) readingMoment(
  ReceiptReading reading,
  DateTime now,
) {
  final today = dateOnly(now);
  final read = reading.date;
  if (read != null && read.isAfter(today)) return (date: today, time: null);
  final date = read == null ? today : dateOnly(read);
  final time = reading.time;
  final toCome = time != null && expenseMoment(date, time, now).isAfter(now);
  return (date: date, time: toCome ? null : time);
}

DateTime? _dateIn(String text) {
  final dmy = _dayMonthYear.firstMatch(text);
  if (dmy != null) {
    final month = _month(dmy.group(2)!);
    if (month != null) {
      return _valid(int.parse(dmy.group(3)!), month, int.parse(dmy.group(1)!));
    }
  }
  final mdy = _monthDayYear.firstMatch(text);
  if (mdy != null) {
    final month = _month(mdy.group(1)!);
    if (month != null) {
      return _valid(int.parse(mdy.group(3)!), month, int.parse(mdy.group(2)!));
    }
  }
  final iso = _isoDate.firstMatch(text);
  if (iso != null) {
    return _valid(
      int.parse(iso.group(1)!),
      int.parse(iso.group(2)!),
      int.parse(iso.group(3)!),
    );
  }
  final numeric = _numericDate.firstMatch(text);
  if (numeric != null) {
    return _valid(
      int.parse(numeric.group(3)!),
      int.parse(numeric.group(2)!),
      int.parse(numeric.group(1)!),
    );
  }
  return null;
}

int? _month(String name) {
  final index = _months.indexOf(name.toLowerCase().substring(0, 3));
  return index < 0 ? null : index + 1;
}

/// The date, or null when the numbers are not a real day (`31/02/2026`).
DateTime? _valid(int year, int month, int day) {
  if (month < 1 || month > 12 || day < 1) return null;
  final date = DateTime(year, month, day);
  return date.month == month ? date : null;
}
