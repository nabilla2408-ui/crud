import 'package:crud/navigator.dart';
import 'package:crud/pages/users/1_UserList/User.List.Data.dart';

void onTap(int id) {
  nav.to('/detail');
  rxSelectedIdX.state = id;
}
