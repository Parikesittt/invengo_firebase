class UserProfile {
  final String uid;
  final String? email;
  final String? name;
  final String? phone;

  UserProfile({
    required this.uid,
    this.email,
    this.name,
    this.phone,
  });

  factory UserProfile.fromMap(String uid, Map<String, dynamic>? map) {
    if (map == null) return UserProfile(uid: uid);
    return UserProfile(
      uid: uid,
      email: map['email'] as String?,
      name: map['name'] as String?,
      phone: map['phone'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{};
    if (email != null) map['email'] = email;
    if (name != null) map['name'] = name;
    if (phone != null) map['phone'] = phone;
    return map;
  }
}
