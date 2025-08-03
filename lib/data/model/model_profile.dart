class Profile {
  final String id;
  final String username;
  final String email;
  final String dateTime;

  Profile({
    required this.id,
    required this.username,
    required this.email,
    required this.dateTime,
  });

  factory Profile.fromMap(Map<String, dynamic> json) => Profile(
    id: json['id'] ?? '',
    username: json['username'] ?? '',
    email: json['email'] ?? '',
    dateTime: json['created_at'], // اختياري
  );

  set value(Null value) {}
}
