import 'package:flutter/material.dart';

abstract class AppRadius {
  AppRadius._();

  static const double none = 0;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double full = 999;

  static const double button = md;
  static const double card = lg;
  static const double bottomSheet = xl;
  static const double chip = sm;

  static double scale(BuildContext context, double value) {
    return value * MediaQuery.textScalerOf(context).scale(1);
  }
}
