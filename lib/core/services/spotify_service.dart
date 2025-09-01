import 'package:new_spotify/core/constant/api_constant.dart';
import 'package:spotify_sdk/spotify_sdk.dart';

class SpotifyService {
  // Connect to Spotify App
  static Future<bool> connect() async {
    return await SpotifySdk.connectToSpotifyRemote(
      clientId: ApiConstants.clientId,
      redirectUrl: ApiConstants.redirectUri,
    );
  }

  // Play a track
  static Future<void> playTrack(String uri) async {
    await SpotifySdk.play(spotifyUri: uri);
  }

  static Future<void> pause() async => await SpotifySdk.pause();
  static Future<void> resume() async => await SpotifySdk.resume();
  static Future<void> skipNext() async => await SpotifySdk.skipNext();
  static Future<void> skipPrevious() async => await SpotifySdk.skipPrevious();
}
