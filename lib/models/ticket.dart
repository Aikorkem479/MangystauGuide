class Ticket {
  final String id;
  final String type; // Ұшақ, Пойыз, Автобус
  final String from;
  final String to;
  final double price;
  final DateTime date;

  Ticket({
    required this.id,
    required this.type,
    required this.from,
    required this.to,
    required this.price,
    required this.date,
  });
}

