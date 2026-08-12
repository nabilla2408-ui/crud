import 'package:crud/pages/users/1_UserList/User.List.Data.dart';
import 'package:flutter/material.dart';
import 'package:states_rebuilder/scr/state_management/rm.dart';

class UserDetail extends StatelessWidget {
  const UserDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('user detail'),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
          SizedBox(width: 8),
        ],
      ),

      body: Center(
        child: OnBuilder.all(
          listenTo: rxUserDetailX,
          onWaiting: () => CircularProgressIndicator(),
          onError: (error, refreshError) => const Text('error'),
          onData: (data) => Column(
            children: [
              Text(data.id.toString()),
              Text(data.name),
              Text(data.email),
              Text(data.gender),
              Text(data.status),
            ],
          ),
        ),
      ),
    );
  }
}
