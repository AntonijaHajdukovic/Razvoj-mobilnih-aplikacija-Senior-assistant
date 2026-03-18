import 'package:flutter/material.dart';
class UserData {
  String? age;
  String? gender;

  bool takesMorningPill = false;
  bool takesAfternoonPill = false;
  bool takesEveningPill = false;

  TimeOfDay? morningTime;
  TimeOfDay? afternoonTime;
  TimeOfDay? eveningTime;

  bool wantsActivityTips = false;
  bool wantsFoodTips = false;
  bool wantsFreeTimeTips = false;
}