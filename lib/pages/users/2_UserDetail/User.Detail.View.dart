import 'package:crud/navigator.dart';
import 'package:crud/pages/users/1_UserList/User.List.Data.dart';
import 'package:crud/pages/users/2_UserDetail/user.Detail.Ctrl.dart';
import 'package:crud/pages/users/3_UserEdit/user.edit.ctrl.dart';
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
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('confirm'),
                    content: Text('yakin nihch???'),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          nav.toDialog(Center(child: CircularProgressIndicator()));
                          deletx();
                          nav.backUntil('/list');
                        },
                        child: Text('ya'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          nav.back();
                        },
                        child: Text('no'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.delete),
          ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          reset();
          nav.to('/edit');
        },
        child: Icon(Icons.edit),
      ),
    );
  }
}
