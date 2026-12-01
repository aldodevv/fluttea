import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

extension NumX on num {
  String toCurrencyIdr({bool withSymbol = true, int decimalDigits = 0}) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: withSymbol ? 'Rp ' : '',
      decimalDigits: decimalDigits,
    );
    return formatter.format(this);
  }

  /// Format desimal Indonesia: `119.22` → `119,22`, `4800` → `4.800`.
  String toDecimalId({int decimalDigits = 2}) {
    final formatter = NumberFormat.decimalPatternDigits(
      locale: 'id_ID',
      decimalDigits: decimalDigits,
    );
    return formatter.format(this);
  }

  Widget get gapW => SizedBox(width: toDouble());

  Widget get gapH => SizedBox(height: toDouble());
}
