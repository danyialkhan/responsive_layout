import 'package:flutter/material.dart';

/// Enum to represent the current device's form factor.
enum FormFactor { Mobile, Tablet, Desktop }

/// A class containing all the sizing information needed to build a responsive UI.
@immutable
class SizingInformation {
  final FormFactor formFactor;
  final Orientation orientation;
  final Size screenSize; // The size of the entire screen
  final Size localWidgetSize; // The size of the widget's container

  const SizingInformation({
    required this.formFactor,
    required this.orientation,
    required this.screenSize,
    required this.localWidgetSize,
  });

  @override
  String toString() {
    return 'FormFactor: $formFactor, Orientation: $orientation, ScreenSize: $screenSize, LocalWidgetSize: $localWidgetSize';
  }
}
