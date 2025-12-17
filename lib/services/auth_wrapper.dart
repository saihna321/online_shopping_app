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
    // Always show the Shopping UI as the app root so users (including admins)
    // can browse and access the Admin panel from Profile. This prevents
    // trapping admins on the AdminScreen as the root widget.
    return const Shopping();
  }
}
