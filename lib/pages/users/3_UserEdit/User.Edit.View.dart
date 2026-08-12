import 'package:flutter/material.dart';

class UserEdit extends StatelessWidget {
  const UserEdit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('user Edit')),
      body: Center(
        child: ElevatedButton(child: Text('ganti'), onPressed: () {}),
      ),
    );
  }
}
