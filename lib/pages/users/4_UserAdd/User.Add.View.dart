import 'package:flutter/material.dart';

class UserAdd extends StatelessWidget {
  const UserAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('user Add')),
      body: Center(
        child: ElevatedButton(child: Text('submit'), onPressed: () {}),
      ),
    );
  }
}
