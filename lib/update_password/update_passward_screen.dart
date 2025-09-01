import 'package:flutter/material.dart';

class UpdatePasswardScreen extends StatelessWidget {
  const UpdatePasswardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          const SizedBox(height: 40),
        const Text(
          'Forget Password',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          'Please enter the verification code we sent to your email address.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black87, height: 1.4),
        ),]
      )
    );
  }
}
