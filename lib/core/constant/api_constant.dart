import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get clientId => dotenv.env['client_id'] ?? "";
  static String get redirectUri => dotenv.env['redirect_uri'] ?? "";
  static const scopes =
      "app-remote-control, user-read-playback-state, user-modify-playback-state";
}
