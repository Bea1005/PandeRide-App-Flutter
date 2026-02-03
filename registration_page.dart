import 'package:flutter/material.dart';
import 'package:pande_ride_app/pages/home_page.dart';
import 'package:pande_ride_app/widgets/mytextfield.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _MyRegistrationState();
}

class _MyRegistrationState extends State<RegistrationPage> { 
  final TextEditingController _fullname = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _password = TextEditingController();

  void _submitData() {
  if (_fullname.text.isEmpty ||
      _email.text.isEmpty ||
      _phone.text.isEmpty ||
      _password.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All fields are required')),
    );
    return;
  } else {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Registration Failed'),
          content: Text(
            "Name: ${_fullname.text}\n"
            "Email: ${_email.text}\n"
            "Phone: ${_phone.text}\n"
            "Password: ${_password.text}\n"
            "\nPlease check your details and try again.",
          ),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}


void _clearData() {
    _fullname.clear();
    _email.clear();
    _phone.clear();
    _password.clear();


    // SUCCESS (temporary)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 32, 138, 35),
        foregroundColor: Colors.white,
        title: const Text(
          "Registration Form",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/boy.png'),
            ),

            const SizedBox(height: 15),

            Divider(
              color: Theme.of(context).colorScheme.secondary,
              thickness: 1.5,
            ),

            const SizedBox(height: 10),

            const Text(
              "Getting Started",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Sign Up to Create an Account",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            MyTextField(
              label: 'Enter Full Name',
              icon: Icons.person_2_outlined,
              controller: _fullname,
            ),

            const SizedBox(height: 15),

            MyTextField(
              label: 'Enter Email',
              icon: Icons.email_outlined,
              controller: _email,
            ),

            const SizedBox(height: 15),

            MyTextField(
              label: 'Enter Phone Number',
              icon: Icons.phone_outlined,
              controller: _phone,
            ),

            const SizedBox(height: 15),

            MyPasswordField(
              label: 'Enter Password',
              icon: Icons.lock_outline,
              controller: _password,
            ),

            const SizedBox(height: 25),

            // ✅ BUTTON INSIDE ROW + EXPANDED (CORRECT)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submitData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

                        const SizedBox(height: 25),


            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clearData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Clear",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Text(
              "Already have an account? Login",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
