import 'package:crud/pages/home.dart';
import 'package:crud/pages/users/1_UserList/User.List.View.dart';
import 'package:crud/pages/users/2_UserDetail/User.Detail.View.dart';
import 'package:crud/pages/users/3_UserEdit/User.Edit.View.dart';
import 'package:crud/pages/users/4_UserAdd/User.Add.View.dart';
import 'package:navigation_builder/navigation_builder.dart';

final nav = NavigationBuilder.create(
  routes: {
    '/': (data) => Home(),
    '/list': (data) => UserList(),
    '/detail': (data) => UserDetail(),
    '/edit': (data) => UserEdit(),
    '/add': (data) => UserAdd(),
  },
);
