class AppConfig {
  static const String baseUrl = 'https://moment-wrap-backend.vercel.app';
  // static const String listAllProducts = '$baseUrl/api/customer/list-all-products';

  // Auth APIs Endpoints
  String get registerUser => '$baseUrl /api/customer/register-customer';
  String get loginUser => '$baseUrl/api/customer/login-customer';
  String get logoutUser => '$baseUrl/api/customer/logout-customer';
  String get changePassword => '$baseUrl/api/customer/change-password';

}
