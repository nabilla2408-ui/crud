import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void printx(http.Response respons) {
  debugPrint(respons.statusCode.toString());
  debugPrint(respons.body);
}

Future<String> httpGetmany() async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var respons = await http.get(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  // debugPrint(response.body.toString());
  printx(respons);
  return respons.body;
}

Future<String> httpGetsingle(String id) async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.get(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );

  // debugPrint(response.body.toString());
  printx(response);
  return response.body;
}

Future<String> httpPost(Map<String, dynamic> data) async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users");
  var response = await http.post(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: data,
  );
  printx(response);
  return response.body;
}

Future<String> httpput(Map<String, dynamic> data, String id) async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.put(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
    body: data,
  );
  printx(response);
  return response.body;
}

Future<String> httpDelete(String id) async {
  var url = Uri.parse("https://gorest.co.in/public/v2/users/$id");
  var response = await http.delete(
    url,
    headers: {'Authorization': "Bearer 1f98f16375c47ab440a617b16d17aac59ff883f96e866fc7741821e5bd566774"},
  );
  printx(response);
  return response.statusCode.toString();
}
