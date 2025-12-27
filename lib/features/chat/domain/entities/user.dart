class User {
  final String id;
  final String name;

  User({required this.id, required this.name});

  String get initials => name.isNotEmpty
      ? name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
      : '';
}
