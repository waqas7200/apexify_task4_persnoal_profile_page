import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileCardPage(),
    );
  }
}

class ProfileCardPage extends StatelessWidget {
  const ProfileCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar as per requirements
      appBar: AppBar(
        title: const Text("Personal Profile Card"),
        backgroundColor: Colors.teal.shade800,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.teal.shade900, // Stylish Dark Background
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Circular Profile Image
              const CircleAvatar(
                radius: 60.0,
                backgroundImage: AssetImage('assets/img.png'), // Aapki image
                backgroundColor: Colors.white,
              ),

              const SizedBox(height: 15.0), // Spacing

              // 2. Name
              const Text(
                'Waqas khan',
                style: TextStyle(
                  fontSize: 35.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                ),
              ),

              // 3. Profession
              Text(
                'FLUTTER DEVELOPER',
                style: TextStyle(
                  color: Colors.teal.shade100,
                  fontSize: 18.0,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Horizontal line for styling
              SizedBox(
                height: 20.0,
                width: 150.0,
                child: Divider(
                  color: Colors.teal.shade100,
                ),
              ),

              const SizedBox(height: 10.0),

              // 4. Contact Info - Phone Card
              const ContactCard(
                icon: Icons.phone,
                text: '+92 330 1547071',
              ),

              // 5. Contact Info - Email Card
              const ContactCard(
                icon: Icons.email,
                text: 'waqas720000@gmail.com',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable Custom Card Widget for clean code
class ContactCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactCard({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.teal.shade900,
        ),
        title: Text(
          text,
          style: TextStyle(
            color: Colors.teal.shade900,
            fontSize: 17.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}