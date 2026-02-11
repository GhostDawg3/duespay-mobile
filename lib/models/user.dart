class AppUser {
  final String uid;
  final String email;
  final String role; // 'admin' or 'member'
  final String orgId;

  AppUser({
    required this.uid,
    required this.email,
    required this.role,
    required this.orgId,
  });

  factory AppUser.fromMap(Map<String, dynamic> data, String uid) {
    return AppUser(
      uid: uid,
      email: data['email'] ?? '',
      role: data['role'] ?? 'member',
      orgId: data['orgId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'role': role,
      'orgId': orgId,
    };
  }
}
