import 'package:crud/domains/user/user.prov.dart';
import 'package:crud/domains/user/user.serv.dart';

void deletx() {
  delet();
  rxUserList.refresh();
  rxUserDetail.refresh();
}
