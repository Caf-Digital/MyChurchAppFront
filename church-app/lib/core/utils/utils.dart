import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// ignore_for_file: unnecessary_string_interpolations
class Utils {


  static String capitalize(String value) {
    if (value.isEmpty) return value;
    final chars = value.characters;
    return chars.first.toUpperCase() + chars.skip(1).toString();
  }

  static String capitalizeEachWord(String value) {
  if (value.trim().isEmpty) return value;

  return value
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .map((word) =>
          word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1))
      .join(' ');
}

  static String toDateTime (DateTime dateTime){
    final date = DateFormat.yMMMEd().format(dateTime);
    final time = DateFormat.Hm().format(dateTime);

    return '$date $time';
  }

  /* ex : Jeudi 5 Février  2026 */
  static String toDate (DateTime dateTime){
    final date = DateFormat.yMMMMEEEEd().format(dateTime);

    return capitalizeEachWord('$date');
  }

  /* ex: Jeudi 5 2026 */
  static String toDateMin(DateTime dateTime){
    final date = DateFormat.yMMMd().format(dateTime);
    return capitalizeEachWord('$date');
  }

  static String toTIme (DateTime dateTime){
    final time = DateFormat.Hm().format(dateTime);

    return '$time';
  }

  static String getMonthName (DateTime dateTime){
    final month = DateFormat.MMMM().format(dateTime);
    return Utils.capitalize('$month');
  }

  static String getDayName (DateTime dateTIme){
    final day = DateFormat.EEEE().format(dateTIme);
    return Utils.capitalize('$day');
  }

}