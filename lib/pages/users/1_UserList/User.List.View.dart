import 'package:crud/navigator.dart';
import 'package:crud/pages/users/1_UserList/User.List.Ctrl.dart';
import 'package:crud/pages/users/1_UserList/User.List.Data.dart';
import 'package:flutter/material.dart';
import 'package:states_rebuilder/scr/state_management/rm.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('user list')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          nav.to('/add');
        },
        child: Icon(Icons.add),
      ),
      body: Center(
        child: OnBuilder.all(
          listenTo: rxUserListX,
          onWaiting: () => CircularProgressIndicator(),
          onError: (error, refreshError) => const Text('error'),
          onData: (data) => ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(data[index].name),
                  subtitle: Text(data[index].email),
                  onTap: () {
                    onTap(data[index].id);
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
