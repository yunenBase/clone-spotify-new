import 'package:flutter/material.dart';
import 'package:new_spotify/views/player/player_contols.dart';
import 'package:provider/provider.dart';
import '../../providers/playback_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final playback = context.watch<PlaybackProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Spotify Home")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Current Track: ${playback.currentTrack.isEmpty ? 'None' : playback.currentTrack}",
          ),
          const SizedBox(height: 20),
          const PlayerControls(),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => playback.playTrack("spotify:track:<TRACK_URI>"),
            child: const Text("Play Demo Track"),
          ),
        ],
      ),
    );
  }
}
