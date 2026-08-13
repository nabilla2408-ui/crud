import 'dart:convert';

import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.prov.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<User?> httpCreate(User? input) async {
  if (input == null) {
    return null;
  }
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = await http.post(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: {'name': input.name, 'email': input.email, 'gender': input.gender, 'status': input.status},
  );
  var result = response.body;
  var datadod = jsonDecode(result);
  var datastring = User.fromMap(datadod);
  rxUserList.state = [datastring, ...rxUserList.state];
  rxUserInput.refresh();
  debugPrint(result);

  return datastring;
}

Future<List<User>> httpReadBanyak() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = await http.get(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  // debugPrint(response.body.toString());
  final data = jsonDecode(response.body);
  List<User> listNew = [];

  for (var element in data) {
    listNew.add(User.fromMap(element));
  }
  // debugPrint(listNew.toString());

  return listNew;
}

Future<User> httpReadSatu() async {
  var id = rxSelectedId.state;
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.get(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );

  // debugPrint(response.body.toString());
  final data = jsonDecode(response.body);

  return User.fromMap(data);
}

Future<User?> httpUpdate(User? input) async {
  if (input == null) {
    return null;
  }
  var id = input.id;
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.put(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: {'name': input.name, 'email': input.email, 'gender': input.gender, 'status': input.status},
  );
  var result = response.body;
  var datadod = jsonDecode(result);
  var datastring = User.fromMap(datadod);
  rxUserDetail.state = datastring;
  var listx = [...rxUserList.state];
  var index = listx.indexWhere((element) => element.id == id);
  listx.removeAt(index);
  listx.insert(index, datastring);
  rxUserList.state = listx;

  rxUserInput.refresh();
  debugPrint(result);

  return datastring;
}

Future<void> httpDelete() async {
  var id = rxSelectedId.state;
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.delete(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  var listx = [...rxUserList.state];
  listx.removeWhere((element) => element.id == id);
  debugPrint(response.statusCode.toString());
  rxUserList.state = listx;
}
