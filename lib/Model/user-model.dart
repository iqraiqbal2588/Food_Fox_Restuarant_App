import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String? id, name, email, password, about, profile, devicetoken, address;
  DateTime? created, updated;
  bool? google;

  UserModel({
    this.address,
    this.about,
    this.created,
    this.email,
    this.id,
    this.name,
    this.password,
    this.profile,
    this.updated,
    this.google,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String?,
      address: map['address'] as String?,
      name: map['name'] as String?,
      email: map['email'] as String?,
      password: map['password'] as String?,
      created: (map['created'] as Timestamp?)?.toDate(),
      updated: (map['updated'] as Timestamp?)?.toDate(),
      about: map['about'] as String?,
      profile: map['profile'] as String?,
      google: map['google'] as bool?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'about': about,
      'profile': profile,
      'created': created,
      'updated': updated,
      'google': google,
    };
  }
}