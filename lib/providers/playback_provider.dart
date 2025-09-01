import 'package:flutter/material.dart';
import '../core/services/spotify_service.dart';

class PlaybackProvider with ChangeNotifier {
  bool _isPlaying = false;
  String _currentTrack = "";
  bool get isPlaying => _isPlaying;
  String get currentTrack => _currentTrack;

  void setTrack(String uri) {
    _currentTrack = uri;
    notifyListeners();
  }

  Future<void> togglePlayPause() async {
    if (_isPlaying) {
      await SpotifyService.pause();
      _isPlaying = false;
    } else {
      await SpotifyService.resume();
      _isPlaying = true;
    }
    notifyListeners();
  }

  Future<void> playTrack(String uri) async {
    await SpotifyService.playTrack(uri);
    _currentTrack = uri;
    _isPlaying = true;
    notifyListeners();
  }
}
