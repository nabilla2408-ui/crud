import 'package:crud/domains/_models/user.dart';
import 'package:crud/domains/user/user.serv.dart';
import 'package:states_rebuilder/states_rebuilder.dart';

final rxUserInput = RM.inject<User?>(() => null);
final rxSelectedId = RM.inject<int>(() => 0);

final rxUserList = RM.injectFuture<List<User>>(() => httpReadBanyak());
final rxUserDetail = RM.injectFuture<User>(() => httpReadSatu());
final rxUserUpdate = RM.injectFuture<User?>(() => httpUpdate(rxUserInput.state));
final rxUserDelete = RM.injectFuture(() => httpDelete());
final rxUserCreate = RM.injectFuture<User?>(() => httpCreate(rxUserInput.state));
