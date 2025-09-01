import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../home/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Center(
        child: auth.connected
            ? const HomePage()
            : ElevatedButton(
                onPressed: () async {
                  await context.read<AuthProvider>().connectSpotify();
                },
                child: const Text("Connect to Spotify"),
              ),
      ),
    );
  }
}
