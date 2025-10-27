import 'package:flutter/cupertino.dart';

extension KeyX on Key {
  String get name => toString().split('\'')[1];
}