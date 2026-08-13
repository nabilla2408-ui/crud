import 'dart:math';

import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.prov.dart';
import 'package:crud/pages/users/4_UserAdd/user.Add.data.dart';
import 'package:word_generator/word_generator.dart';

void createx() {
  var newdata = User();
  newdata.name = namectrl.text;
  newdata.email = emailctrl.text;
  newdata.gender = genderctrl.text;
  newdata.status = statusctrl.text;
  rxUserInput.state = newdata;
  usercreate.refresh();
}

void dataacak() {
  namectrl.text = WordGenerator().generateUsername();
  emailctrl.text = WordGenerator().generateEmail();
  var gender = Random().nextBool() ? 'female' : 'male';
  var status = Random().nextBool() ? 'inactive' : 'active';
  genderctrl.text = gender;
  statusctrl.text = status;
}

void clear() {
  namectrl.clear();
  emailctrl.clear();
  genderctrl.clear();
  statusctrl.clear();
}
