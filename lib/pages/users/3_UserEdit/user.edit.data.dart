import 'package:crud/domains/user/user.prov.dart';
import 'package:flutter/material.dart';

var namectrl = TextEditingController(text: userdetail.state.name);
var emailctrl = TextEditingController(text: userdetail.state.email);
var genderctrl = TextEditingController(text: userdetail.state.gender);
var statusctrl = TextEditingController(text: userdetail.state.status);
var idctrl = TextEditingController(text: userdetail.state.id.toString());

var userupdate = rxUserUpdate;
var userselec = rxSelectedId.state;
var userdetail = rxUserDetail;
