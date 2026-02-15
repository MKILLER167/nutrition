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
import 'package:nutrition_client/src/protocol/protocol.dart' as _i2;

abstract class Todo implements _i1.SerializableModel {
  Todo._({
    this.id,
    required this.title,
    this.description,
    required this.completed,
    this.isStarred,
    this.createdAt,
    this.updatedAt,
    this.dueDate,
    this.completedAt,
    this.priority,
    this.category,
    this.tags,
    this.userId,
    this.color,
    this.reminder,
    this.position,
  });

  factory Todo({
    int? id,
    required String title,
    String? description,
    required bool completed,
    bool? isStarred,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueDate,
    DateTime? completedAt,
    int? priority,
    String? category,
    List<String>? tags,
    int? userId,
    String? color,
    DateTime? reminder,
    int? position,
  }) = _TodoImpl;

  factory Todo.fromJson(Map<String, dynamic> jsonSerialization) {
    return Todo(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      completed: jsonSerialization['completed'] as bool,
      isStarred: jsonSerialization['isStarred'] as bool?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      priority: jsonSerialization['priority'] as int?,
      category: jsonSerialization['category'] as String?,
      tags: jsonSerialization['tags'] == null
          ? null
          : _i2.Protocol().deserialize<List<String>>(jsonSerialization['tags']),
      userId: jsonSerialization['userId'] as int?,
      color: jsonSerialization['color'] as String?,
      reminder: jsonSerialization['reminder'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['reminder']),
      position: jsonSerialization['position'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String? description;

  bool completed;

  bool? isStarred;

  DateTime? createdAt;

  DateTime? updatedAt;

  DateTime? dueDate;

  DateTime? completedAt;

  int? priority;

  String? category;

  List<String>? tags;

  int? userId;

  String? color;

  DateTime? reminder;

  int? position;

  /// Returns a shallow copy of this [Todo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Todo copyWith({
    int? id,
    String? title,
    String? description,
    bool? completed,
    bool? isStarred,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueDate,
    DateTime? completedAt,
    int? priority,
    String? category,
    List<String>? tags,
    int? userId,
    String? color,
    DateTime? reminder,
    int? position,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Todo',
      if (id != null) 'id': id,
      'title': title,
      if (description != null) 'description': description,
      'completed': completed,
      if (isStarred != null) 'isStarred': isStarred,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (priority != null) 'priority': priority,
      if (category != null) 'category': category,
      if (tags != null) 'tags': tags?.toJson(),
      if (userId != null) 'userId': userId,
      if (color != null) 'color': color,
      if (reminder != null) 'reminder': reminder?.toJson(),
      if (position != null) 'position': position,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TodoImpl extends Todo {
  _TodoImpl({
    int? id,
    required String title,
    String? description,
    required bool completed,
    bool? isStarred,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueDate,
    DateTime? completedAt,
    int? priority,
    String? category,
    List<String>? tags,
    int? userId,
    String? color,
    DateTime? reminder,
    int? position,
  }) : super._(
         id: id,
         title: title,
         description: description,
         completed: completed,
         isStarred: isStarred,
         createdAt: createdAt,
         updatedAt: updatedAt,
         dueDate: dueDate,
         completedAt: completedAt,
         priority: priority,
         category: category,
         tags: tags,
         userId: userId,
         color: color,
         reminder: reminder,
         position: position,
       );

  /// Returns a shallow copy of this [Todo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Todo copyWith({
    Object? id = _Undefined,
    String? title,
    Object? description = _Undefined,
    bool? completed,
    Object? isStarred = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
    Object? dueDate = _Undefined,
    Object? completedAt = _Undefined,
    Object? priority = _Undefined,
    Object? category = _Undefined,
    Object? tags = _Undefined,
    Object? userId = _Undefined,
    Object? color = _Undefined,
    Object? reminder = _Undefined,
    Object? position = _Undefined,
  }) {
    return Todo(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      completed: completed ?? this.completed,
      isStarred: isStarred is bool? ? isStarred : this.isStarred,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
      dueDate: dueDate is DateTime? ? dueDate : this.dueDate,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
      priority: priority is int? ? priority : this.priority,
      category: category is String? ? category : this.category,
      tags: tags is List<String>? ? tags : this.tags?.map((e0) => e0).toList(),
      userId: userId is int? ? userId : this.userId,
      color: color is String? ? color : this.color,
      reminder: reminder is DateTime? ? reminder : this.reminder,
      position: position is int? ? position : this.position,
    );
  }
}
