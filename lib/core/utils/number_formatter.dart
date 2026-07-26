import 'package:intl/intl.dart';

/// Formats an integer with Indonesian dot separators.
/// Examples: 1000 → "1.000", 1000000 → "1.000.000"
String formatNumber(int n) => NumberFormat.decimalPattern('id').format(n);
