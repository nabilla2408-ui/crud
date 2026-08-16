import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.serv.dart';
import 'package:states_rebuilder/states_rebuilder.dart';

final rxUserInput = RM.inject<User?>(() => null);
final rxSelectedId = RM.inject<int>(() => 0);

final rxUserList = RM.injectFuture<List<User>>(() => readlist());
final rxUserDetail = RM.injectFuture<User>(() => readsingle(rxSelectedId.state.toString()));
final rxUserUpdate = RM.injectFuture<User?>(() => update(rxUserInput.state));
final rxUserDelete = RM.injectFuture(() => delet());
final rxUserCreate = RM.injectFuture<User?>(() => create(rxUserInput.state));
