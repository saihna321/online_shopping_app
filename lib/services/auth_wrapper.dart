import 'package:flutter/material.dart';

import '../widgets/shopping.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Allow all users (logged in or not) to browse
    return const Shopping();
  }
}
