import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/playback_provider.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    final playback = context.watch<PlaybackProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.skip_previous),
          onPressed: () {}, // bisa tambah skipPrevious() nanti
        ),
        IconButton(
          icon: Icon(playback.isPlaying ? Icons.pause : Icons.play_arrow),
          onPressed: () => playback.togglePlayPause(),
        ),
        IconButton(
          icon: const Icon(Icons.skip_next),
          onPressed: () {}, // bisa tambah skipNext() nanti
        ),
      ],
    );
  }
}
