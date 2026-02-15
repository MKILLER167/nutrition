import 'dart:io';

import 'package:nutrition_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    hide Protocol;

// This is the main entry point - where everything starts
void main(List<String> args) async {
  // Start the Serverpod server
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  // Start listening for requests
  await pod.start();
}
