abstract final class TransactionChargeCalculator {
  const TransactionChargeCalculator._();

  static const double minSendMoneyAmount = 100.0;
  static const double chargePerThousand = 20.0;
  static const double baseSubThousandCharge = 5.0;

  /// Charges 20 Tk per 1000 Tk, plus 5 Tk for any remaining amount (< 1000 Tk).
  static double calculateSendMoneyCharge(double amount) {
    if (amount <= 0) return 0.0;
    final thousands = amount ~/ 1000;
    final remainder = amount % 1000;
    final baseCharge = thousands * chargePerThousand;
    final remainderCharge = remainder > 0 ? baseSubThousandCharge : 0.0;
    return baseCharge + remainderCharge;
  }
}
