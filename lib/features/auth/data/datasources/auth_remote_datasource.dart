class AuthRemoteDataSource {
  Future<void> register(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    await Future.delayed(Duration(seconds: 2));
    // call API here
  }

  Future<void> login(String name, String password) async {
    await Future.delayed(Duration(seconds: 2));
    // call API here
  }
}
