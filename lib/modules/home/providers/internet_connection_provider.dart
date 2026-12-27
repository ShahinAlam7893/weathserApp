import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

enum ConnectionStatus{
  connected, disconnected
}

final internetStatusStreamProvider = StreamProvider<ConnectionStatus>((ref) {
  final controller = StreamController<ConnectionStatus>();
  final checker = InternetConnectionChecker();

  void updateStatus() async{
    final hasConnection = await checker.hasConnection;
    controller.add(
      hasConnection ? ConnectionStatus.connected : ConnectionStatus.disconnected,
    );
  }
  updateStatus();

  final subscription = Connectivity().onConnectivityChanged.listen((_){
    updateStatus();
  });

  ref.onDispose((){
    subscription.cancel();
    controller.close();
  });
  return controller.stream;
});