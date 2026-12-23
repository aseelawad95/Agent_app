import 'package:flutter/material.dart';

extension ResponsiveExtension on BuildContext {
  static const double designWidth = 430;
  static const double designHeight = 932;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  double get _scaleW => (screenWidth / designWidth).clamp(0.85, 1.2);
  double get _scaleH => (screenHeight / designHeight).clamp(0.85, 1.2);

  double w(double value) => value * _scaleW;
  double h(double value) => value * _scaleH;
  double r(double value) => w(value);
  double sp(double value) => w(value);

  // Spacing
  double get xs => w(4);
  double get sm => w(8);
  double get md => w(16);
  double get lg => w(24);
  double get xl => w(32);

  // Radius
  double get cardRadius => r(20);
  double get fieldRadius => r(14);
  double get buttonRadius => r(30);
}