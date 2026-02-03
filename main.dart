import 'package:flutter/material.dart';
import 'package:pande_ride_app/pages/dashboard_page.dart';

void main() {
  runApp(const PandeRideApp());
}

/// Root of the app
class PandeRideApp extends StatelessWidget {
  const PandeRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pande Ride App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 32, 138, 35),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}

/// FIRST PAGE (Landing Page)
class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 32, 138, 35),
        foregroundColor: Colors.white,
        title: const Text(
          'Pande Ride App',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo
            const AppImage(),
            const SizedBox(height: 16),

            const Text(
              'Welcome to Pande Ride App',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold ),
            ),
            const SizedBox(height: 20),

            
            const Text(
              '“Mainit na Pandesal, Hatid Hanggang Sa’yo.”',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 30),

            // GO TO HOME PAGE
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyDashboard(),
                  ),
                );
              },
              child: const Text('Get Started'),
            ),

            SizedBox(height: 150, width: 300,),
            Text(
              "Copyright © 2026 Soleta Apps. All rights reserved.",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// MY LOGO
class AppImage extends StatelessWidget {
  const AppImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/pandelogo.png',
      width: 150,
      height: 150,
      fit: BoxFit.contain,
    );
  }
}



