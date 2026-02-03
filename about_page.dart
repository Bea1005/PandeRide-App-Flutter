import 'package:flutter/material.dart';
 
class MyAboutPage extends StatelessWidget {
  const MyAboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: const Text('About Page'),
        backgroundColor: const Color.fromARGB(255, 32, 138, 35),
        foregroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.info, size: 50),
            SizedBox(width: 10),
            Text(
              'This is the About Page of the App.',
              style: TextStyle(fontSize: 20),
            ),
          ],
        )
      )
    );
  }
}
