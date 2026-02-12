import 'package:church_app/core/utils/utils.dart';
import 'package:flutter/material.dart';

class UserModel {
  final String user;
  final String name;
  final String firstName;
  final Widget? profilImg;
  final String? profilImagePath;
  final String responsabilty;

  UserModel({
    required this.user,
    required this.name, 
    required this.firstName, 
    this.profilImg = const Icon(Icons.account_circle),
    this.responsabilty = "Member", 
    this.profilImagePath
    });

  String nameLabel (){
    final nameFirst = name[0];
    return '${Utils.capitalize(firstName)} ${Utils.capitalize(nameFirst)}. , ${Utils.capitalize(responsabilty)}';
  }
}