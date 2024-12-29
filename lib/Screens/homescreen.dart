import 'package:flutter/material.dart';
import 'Tesla_Screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            TextButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TeslaScreen(),
                      ));
                },
                child: Text("Tesla_Screen")),

          ],
        ),
      ),
    );
  }
}
