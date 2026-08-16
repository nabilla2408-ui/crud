import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.prov.dart';
import 'package:crud/pages/users/3_UserEdit/user.edit.data.dart';
import 'package:flutter/material.dart';

void editx() {
  var update = User();
  update.id = int.parse(idctrl.text);
  update.name = namectrl.text;
  update.email = emailctrl.text;
  update.gender = genderctrl.text;
  update.status = statusctrl.text;
  rxUserInput.state = update;
  userupdate.refresh();
  // debugPrint('aaaaaaaa');
}

void reset() {
  idctrl.text = userdetail.state.id.toString();
  namectrl.text = userdetail.state.name;
  emailctrl.text = userdetail.state.email;
  genderctrl.text = userdetail.state.gender;
  statusctrl.text = userdetail.state.status;
  debugPrint('pppp');
  debugPrint(rxUserDetail.toString());
  debugPrint(userdetail.toString());
}
