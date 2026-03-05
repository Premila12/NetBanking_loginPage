import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 11, 23, 59),
        title: Row(
          children: [
            Image.asset("assets/images/hdfc_logo.png", height: 100, width: 100),
          ],
        ),
      ),
      body: Container(child: const Text('Hello Welcome to HDFC Bank .')),
    );
  }
}
