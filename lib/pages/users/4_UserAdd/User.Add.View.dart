import 'package:crud/navigator.dart';
import 'package:crud/pages/users/4_UserAdd/user.Add.ctrl.dart';
import 'package:crud/pages/users/4_UserAdd/user.Add.data.dart';
import 'package:flutter/material.dart';
import 'package:states_rebuilder/states_rebuilder.dart';

class UserAdd extends StatelessWidget {
  const UserAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('user Add')),
      body: Center(
        child: Column(
          spacing: 15,
          children: [
            TextField(
              controller: namectrl,
              decoration: InputDecoration(label: Text('name'), border: OutlineInputBorder()),
            ),
            TextField(
              controller: emailctrl,
              decoration: InputDecoration(label: Text('email'), border: OutlineInputBorder()),
            ),
            TextField(
              controller: genderctrl,
              decoration: InputDecoration(label: Text('gender'), border: OutlineInputBorder()),
            ),
            TextField(
              controller: statusctrl,
              decoration: InputDecoration(label: Text('status'), border: OutlineInputBorder()),
            ),
            ElevatedButton(
              onPressed: () {
                createx();
              },
              child: OnBuilder.orElse(
                listenTo: usercreate,
                orElse: (data) => Text('submit'),
                onWaiting: () => CircularProgressIndicator(),
                sideEffects: SideEffects.onOrElse(
                  orElse: (data) {
                    if (data != null) {
                      nav.backUntil('/list');
                      clear();
                    }
                  },
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                dataacak();
              },
              child: Text('acak data '),
            ),
          ],
        ),
      ),
    );
  }
}
