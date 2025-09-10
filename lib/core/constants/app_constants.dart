import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  // API Endpoints - MockAPI.io
  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'https://6847f0a9ec44b9f3493ee29c.mockapi.io';
  static String get usersEndpoint => dotenv.env['USERS_ENDPOINT'] ?? '/users';
  static String get loginEndpoint => dotenv.env['LOGIN_ENDPOINT'] ?? '/users';
  static String get registerEndpoint =>
      dotenv.env['REGISTER_ENDPOINT'] ?? '/users';
  static String get logoutEndpoint => dotenv.env['LOGOUT_ENDPOINT'] ?? '/users';
  static String get userEndpoint => dotenv.env['USER_ENDPOINT'] ?? '/users';

  // Storage Keys
  static String get userTokenKey =>
      dotenv.env['USER_TOKEN_KEY'] ?? 'user_token';
  static String get userDataKey => dotenv.env['USER_DATA_KEY'] ?? 'user_data';
  static String get isLoggedInKey =>
      dotenv.env['IS_LOGGED_IN_KEY'] ?? 'is_logged_in';

  // Validation
  static int get minPasswordLength =>
      int.tryParse(dotenv.env['MIN_PASSWORD_LENGTH'] ?? '6') ?? 6;
  static int get maxPasswordLength =>
      int.tryParse(dotenv.env['MAX_PASSWORD_LENGTH'] ?? '50') ?? 50;
  static int get maxEmailLength =>
      int.tryParse(dotenv.env['MAX_EMAIL_LENGTH'] ?? '100') ?? 100;

  // UI Constants
  static double get defaultPadding =>
      double.tryParse(dotenv.env['DEFAULT_PADDING'] ?? '16.0') ?? 16.0;
  static double get defaultRadius =>
      double.tryParse(dotenv.env['DEFAULT_RADIUS'] ?? '12.0') ?? 12.0;
  static double get defaultElevation =>
      double.tryParse(dotenv.env['DEFAULT_ELEVATION'] ?? '2.0') ?? 2.0;
}
