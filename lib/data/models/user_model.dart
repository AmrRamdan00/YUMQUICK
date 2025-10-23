class UserModel {
  final String userEmail;
  final String password;
  final String usercode;
  final String userName;

  UserModel({
    required this.userEmail,
    required this.password,
    required this.usercode,
    required this.userName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userEmail: json['userEmail'] ?? '',
      password: json['password'] ?? '',
      usercode: json['usercode'] ?? '',
      userName:
          json['userName'] ??
          json['name'] ??
          _generateUserName(json['userEmail'] ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userEmail': userEmail,
      'password': password,
      'usercode': usercode,
      'userName': userName,
    };
  }

  /// Generate a display name from email if no name is provided
  static String _generateUserName(String email) {
    if (email.isEmpty) return 'User';

    // Extract name part from email (before @)
    final namePart = email.split('@').first;

    // Convert to title case
    if (namePart.isEmpty) return 'User';

    // Replace dots and underscores with spaces and capitalize
    final cleanName = namePart
        .replaceAll('.', ' ')
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : '',
        )
        .where((word) => word.isNotEmpty)
        .join(' ');

    return cleanName.isNotEmpty ? cleanName : 'User';
  }
}
