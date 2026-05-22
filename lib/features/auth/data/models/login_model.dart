class LoginModel {
  final String emailOrPhone;
  final String password;

  LoginModel({required this.emailOrPhone, required this.password});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      emailOrPhone: json['emailOrPhone'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'emailOrPhone': emailOrPhone, 'password': password};
  }
}
