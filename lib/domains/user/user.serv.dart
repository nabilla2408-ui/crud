import 'dart:convert';

import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.prov.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

Future<void> httpCreate() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = http.post(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: (),
  );
  debugPrint(response.toString());
}

Future<List<User>> httpReadBanyak() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = await http.get(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  debugPrint(response.body.toString());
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

  debugPrint(response.body.toString());
  final data = jsonDecode(response.body);

  return User.fromMap(data);
}

Future<void> httpUpdate() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = http.post(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: (),
  );
  debugPrint(response.toString());
}

Future<void> httpDelete() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = http.post(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  debugPrint(response.toString());
}
