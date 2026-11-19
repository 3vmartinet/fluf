import 'package:material_ui/material_ui.dart';

extension RouteExtensions on Route {
  bool get isRoot => settings.name == "/";
  bool isNamed(String name) => settings.name == name;
}
