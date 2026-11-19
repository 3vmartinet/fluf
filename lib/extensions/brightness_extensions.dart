import 'package:material_ui/material_ui.dart';

extension BrightnessExtensions on Brightness {
  bool get isDark => this == Brightness.dark;
}
