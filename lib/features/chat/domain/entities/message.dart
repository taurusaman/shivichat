class Message {
  final String id;
  final String text;
  final bool isSender;
  final DateTime time;

  Message({
    required this.id,
    required this.text,
    required this.isSender,
    required this.time,
  });
}
