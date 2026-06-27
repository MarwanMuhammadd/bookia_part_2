import 'dart:convert';

import 'package:bookia_store/feature/auth/data/models/auth_model/user.dart';

import 'data.dart';

class ProfileModel {
  User? data;
  String? message;
  List<dynamic>? error;
  int? status;

  ProfileModel({this.data, this.message, this.error, this.status});

  factory ProfileModel.fromMap(Map<String, dynamic> data) => ProfileModel(
    data: data['data'] == null
        ? null
        : User.fromMap(data['data'] as Map<String, dynamic>),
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
  /// Parses the string and returns the resulting Json object as [ProfileModel].
  factory ProfileModel.fromJson(String data) {
    return ProfileModel.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [ProfileModel] to a JSON string.
  String toJson() => json.encode(toMap());
}
