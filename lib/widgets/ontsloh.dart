import 'package:flutter/material.dart';
import 'package:online_shopping_app/screens/categories_screen.dart';
import 'package:online_shopping_app/widgets/GradientCard.dart';

class OntslohBaraa extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.center,
      child: SizedBox(
        width: 380,
        child: Column(
          children: [
            GradientCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Онцлох',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'загварууд',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 71, 72, 78),
                          foregroundColor: Colors.white,
                          elevation: 8,
                          shadowColor: Colors.black,
                        ),
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (builder) => CategoriesScreen(),
                          //   ),
                          // );
                        },
                        child: Text('Бараа үзэх'),
                      ),
                    ],
                  ),
                  Image.asset('assets/images/ontsloh.png'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
