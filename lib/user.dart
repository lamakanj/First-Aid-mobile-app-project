import 'package:flutter/material.dart';
class User {
  final String name;
  final String password;

  User({required this.name, required this.password});
}
List<User> users = [
  User(name: "lama", password: "1234"),
  User(name: "ahmad", password: "abcd"),
];