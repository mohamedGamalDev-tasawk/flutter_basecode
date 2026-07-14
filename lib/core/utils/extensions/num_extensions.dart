import 'package:intl/intl.dart';

extension NumExtensions on num {
  String toCurrency([String symbol = '\$']) {
    return NumberFormat.currency(symbol: symbol).format(this);
  }
}
