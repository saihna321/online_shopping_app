import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: const [
                    Icon(Icons.arrow_back, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Буцах",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopify_sharp, size: 40, color: Colors.white),
                  SizedBox(width: 12),
                  Text(
                    "Avdar.mn",
                    style: TextStyle(
                      fontSize: 28,
                      fontFamily: 'Montserrat',
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            ElevatedButton(onPressed: () {}, child: Text('Нэвтрэх')),
            SizedBox(height: 20),
            Text("Шинэ хэрэглэгч бол:"),
            ElevatedButton(onPressed: () {}, child: Text('Бүртгүүлэх')),
          ],
        ),
      ),
    );
  }
}
