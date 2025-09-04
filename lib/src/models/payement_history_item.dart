class PaymentHistoryItem {
  final int amount;
  final String method;
  final String name;
  final DateTime date;

  PaymentHistoryItem({
    required this.amount,
    required this.method,
    required this.name,
    required this.date,
  });
}
