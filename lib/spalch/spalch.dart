import 'package:flutter/material.dart';
import 'package:task2/signup/signup_page.dart';

class Spalch extends StatefulWidget {
  const Spalch({super.key});

  @override
  State<Spalch> createState() => _SpalchState();
}

class _SpalchState extends State<Spalch> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SignupPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff001F3F),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo 1.png'),
            Image.asset('assets/images/Frame 1.png'),
          ],
        ),
      ),
    );
  }
}