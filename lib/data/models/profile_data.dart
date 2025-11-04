class ProfileData {
  ProfileData({
    required this.loginUsername,
    required this.displayName,
    required this.phone,
    required this.address,
    this.imagePath,
  });

  final String loginUsername;
  final String displayName;
  final String phone;
  final String address;
  final String? imagePath;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'loginUsername': loginUsername,
      'displayName': displayName,
      'phone': phone,
      'address': address,
      'imagePath': imagePath,
    };
  }

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      loginUsername: json['loginUsername'] as String,
      displayName: json['displayName'] as String,
      phone: json['phone'] as String? ?? '',
      address: json['address'] as String? ?? '',
      imagePath: json['imagePath'] as String?,
    );
  }
}
