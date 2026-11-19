import 'dart:developer';

import 'package:material_ui/material_ui.dart';

extension ObjectScopeExtensions<T, R> on T {
  R let(R Function(T) callback) => callback(this);

  T also(void Function(T) callback) {
    callback(this);
    return this;
  }

  void logType(String message) => log(message, name: runtimeType.toString());

  TARGET? tryCast<TARGET>() => this is TARGET ? this as TARGET : null;

  WidgetStateProperty<T> asWidgetStateProperty({Map<WidgetState, T>? states}) {
    return WidgetStateProperty.resolveWith((appliedStates) {
      for (final state in appliedStates) {
        if (states?.containsKey(state) == true) {
          return states?[state] ?? this;
        }
      }
      return this;
    });
  }
}
