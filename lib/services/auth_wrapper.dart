import 'package:flutter/material.dart';

import '../widgets/shopping.dart';
import '../screens/admin_screen.dart';
import 'admin_service.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Allow all users (logged in or not) to browse
    // Admin check is done in a wrapper
    return const _AdminCheckWrapper();
  }
}

class _AdminCheckWrapper extends StatelessWidget {
  const _AdminCheckWrapper();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: AdminService().isAdmin(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final isAdmin = snapshot.data ?? false;
        return isAdmin ? const AdminScreen() : const Shopping();
      },
    );
  }
}
