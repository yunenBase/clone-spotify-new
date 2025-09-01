import 'package:flutter/material.dart';
import '../core/services/spotify_service.dart';

class AuthProvider with ChangeNotifier {
  bool _connected = false;
  String _status = "Not connected";
  String get status => _status;
  bool get connected => _connected;

  Future<void> connectSpotify() async {
    try {
      _status = "Connecting to Spotify...";
      notifyListeners();
      print(_status);

      _connected = await SpotifyService.connect();

      if (_connected) {
        _status = "✅ Connected to Spotify";
      } else {
        _status = "❌ Failed to connect to Spotify";
      }
      print(_status);
      notifyListeners();
    } catch (e, stacktrace) {
      _status = "Error connecting to Spotify: $e";
      print(_status);
      print(stacktrace);
      notifyListeners();
    }
  }
}
