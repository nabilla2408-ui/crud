import 'package:crud/navigator.dart';
import 'package:crud/pages/users/3_UserEdit/user.edit.ctrl.dart';
import 'package:crud/pages/users/3_UserEdit/user.edit.data.dart';
import 'package:flutter/material.dart';
import 'package:states_rebuilder/states_rebuilder.dart';

class UserEdit extends StatelessWidget {
  UserEdit({super.key}) {
    // letakann di sini resetnya
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('user Edit')),
      body: Center(
        child: Column(
          spacing: 15,
          children: [
            TextField(
              controller: idctrl,
              enabled: false,
              decoration: InputDecoration(label: Text('id'), border: OutlineInputBorder()),
            ),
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
                editx();
              },
              child: OnBuilder.orElse(
                listenTo: userupdate,
                orElse: (data) => Text('submit'),
                onWaiting: () => CircularProgressIndicator(),
                sideEffects: SideEffects.onOrElse(
                  orElse: (data) {
                    if (data != null) {
                      nav.backUntil('/detail');
                      // userupdate.refresh();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
