/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:nutrition_client/src/protocol/protocols/todo.dart' as _i3;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i4;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i5;
import 'protocol.dart' as _i6;

/// {@category Endpoint}
class EndpointTodo extends _i1.EndpointRef {
  EndpointTodo(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'todo';

  _i2.Future<List<_i3.Todo>> getAllTodos() =>
      caller.callServerEndpoint<List<_i3.Todo>>(
        'todo',
        'getAllTodos',
        {},
      );

  _i2.Future<_i3.Todo> addTodo({
    required String title,
    String? description,
    int? priority,
    String? category,
    List<String>? tags,
    DateTime? dueDate,
    String? color,
    DateTime? reminder,
  }) => caller.callServerEndpoint<_i3.Todo>(
    'todo',
    'addTodo',
    {
      'title': title,
      'description': description,
      'priority': priority,
      'category': category,
      'tags': tags,
      'dueDate': dueDate,
      'color': color,
      'reminder': reminder,
    },
  );

  _i2.Future<_i3.Todo> updateTodo(_i3.Todo todo) =>
      caller.callServerEndpoint<_i3.Todo>(
        'todo',
        'updateTodo',
        {'todo': todo},
      );

  _i2.Future<_i3.Todo> completeTodo(int id) =>
      caller.callServerEndpoint<_i3.Todo>(
        'todo',
        'completeTodo',
        {'id': id},
      );

  _i2.Future<void> deleteTodo(int id) => caller.callServerEndpoint<void>(
    'todo',
    'deleteTodo',
    {'id': id},
  );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i4.Caller(client);
    serverpod_auth_core = _i5.Caller(client);
  }

  late final _i4.Caller serverpod_auth_idp;

  late final _i5.Caller serverpod_auth_core;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i6.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    todo = EndpointTodo(this);
    modules = Modules(this);
  }

  late final EndpointTodo todo;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {'todo': todo};

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
