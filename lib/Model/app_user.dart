/// المستخدم اللي سجل دخول.
class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.isDemo = false,
  });

  final String id;
  final String name;
  final String email;

  /// true لما التطبيق شغال من غير فايربيز (وضع تجريبي).
  final bool isDemo;

  /// أول حرف من الاسم، بيتعرض جوه الدايرة في شاشة الحساب.
  String get initial {
    if (name.trim().isEmpty) {
      return '?';
    }
    return name.trim().substring(0, 1).toUpperCase();
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'isDemo': isDemo,
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: (json['id'] ?? '') as String,
      name: (json['name'] ?? '') as String,
      email: (json['email'] ?? '') as String,
      isDemo: (json['isDemo'] as bool?) ?? false,
    );
  }
}
