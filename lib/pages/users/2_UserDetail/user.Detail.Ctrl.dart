import 'package:crud/domains/user/user.prov.dart';
import 'package:crud/domains/user/user.serv.dart';

void deletx() {
  httpDelete();
  rxUserList.refresh();
}
