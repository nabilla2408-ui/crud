import 'dart:convert';

import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.prov.dart';
import 'package:crud/pages/serch/http/http.dart';

Future<List<User>> readlist() async {
  var datajson = await httpGetmany();
  var datamap = jsonDecode(datajson);
  List<User> listNew = [];
  for (var element in datamap) {
    listNew.add(User.fromMap(element));
  }

  return listNew;
}

Future<User> readsingle(String id) async {
  var datajson = await httpGetsingle(id);
  var datamap = jsonDecode(datajson);

  var userx = User.fromMap(datamap);
  return userx;
}

Future<User?> create(User? input) async {
  if (input == null) {
    return null;
  }
  final data = input.toMapwithoutid();
  final datajson = await httpPost(data);
  final datamap = jsonDecode(datajson);
  final createduser = User.fromMap(datamap);
  rxUserList.state = [createduser, ...rxUserList.state];
  rxUserInput.refresh();
  // debugPrint(result);

  return createduser;
}

Future<User?> update(User? input) async {
  if (input == null) {
    return null;
  }
  var id = rxSelectedId.state.toString();
  final data = input.toMapwithoutid();
  final datajson = await httpput(data, id);
  final datamap = jsonDecode(datajson);
  final updateuser = User.fromMap(datamap);
  rxUserDetail.state = updateuser;
  var listx = [...rxUserList.state];
  var index = listx.indexWhere((element) => element.id == input.id);
  listx.removeAt(index);
  listx.insert(index, updateuser);
  rxUserList.state = [...listx];

  rxUserInput.refresh();
  // debugPrint(result);

  return updateuser;
}

Future<void> delet() async {
  var id = rxSelectedId.state.toString();

  var respons = await httpDelete(id);
  if (respons == '240') {
    var listx = [...rxUserList.state];
    listx.removeWhere((element) => element.id.toString() == id);
    rxUserList.state = listx;
  }
}
