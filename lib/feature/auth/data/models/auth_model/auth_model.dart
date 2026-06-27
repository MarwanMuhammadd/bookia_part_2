import 'dart:convert';

import 'data.dart';

class AuthModel {
  Data? data;
  String? message;
  List<dynamic>? error;
  int? status;

  AuthModel({this.data, this.message, this.error, this.status});

  factory AuthModel.fromMap(Map<String, dynamic> data) => AuthModel(
    data: data['data'] == null
        ? null
        : Data.fromMap(data['data'] as Map<String, dynamic>),
    message: data['message'] as String?,
    error: data['error'] as List<dynamic>?,
    status: data['status'] as int?,
  );

  Map<String, dynamic> toMap() => {
    'data': data?.toMap(),
    'message': message,
    'error': error,
    'status': status,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [AuthModel].
  factory AuthModel.fromJson(String data) {
    return AuthModel.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [AuthModel] to a JSON string.
  String toJson() => json.encode(toMap());
}
