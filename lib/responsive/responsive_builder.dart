import 'package:flutter/material.dart';

import 'responsive_sizing_info.dart';

/// A robust responsive layout widget that handles both form factor and orientation.
///
/// It takes `OrientationLayout` objects for `mobile`, `tablet`, and `desktop`.
/// This allows you to specify different widgets not only for screen sizes but also
/// for portrait vs. landscape orientations.
///
/// It provides sensible fallbacks:
/// - If a `landscape` widget is not provided for a given layout, it uses the `portrait` widget.
/// - If `desktop` layout is not provided, it uses `tablet`.
/// - If `tablet` layout is not provided, it uses `mobile`.
class ResponsiveLayout extends StatelessWidget {
  /// The layout for mobile screens. (Required)
  final OrientationLayout mobile;

  /// The layout for tablet screens.
  /// If null, the `mobile` layout is used.
  final OrientationLayout? tablet;

  /// The layout for desktop screens.
  /// If null, the `tablet` layout is used (which then falls back to `mobile`).
  final OrientationLayout? desktop;

  /// Breakpoints for screen widths.
  final double mobileBreakpoint;
  final double tabletBreakpoint;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.mobileBreakpoint = 600,
    this.tabletBreakpoint = 1200,
  });

  // --- Static helper methods remain the same ---
  static bool isMobile(BuildContext context, {double breakpoint = 600}) => MediaQuery.of(context).size.width < breakpoint;

  static bool isTablet(BuildContext context, {double mobileBreakpoint = 600, double tabletBreakpoint = 1200}) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context, {double breakpoint = 1200}) => MediaQuery.of(context).size.width >= breakpoint;

  @override
  Widget build(BuildContext context) {
    // We need orientation from MediaQuery, but width-based decisions
    // should come from LayoutBuilder for performance.
    final Orientation orientation = MediaQuery.of(context).orientation;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;

        // STEP 1: Determine the correct OrientationLayout based on width.
        // The fallback logic is clean and cascaded.
        final OrientationLayout chosenLayout;
        if (width >= tabletBreakpoint) {
          chosenLayout = desktop ?? tablet ?? mobile;
        } else if (width >= mobileBreakpoint) {
          chosenLayout = tablet ?? mobile;
        } else {
          chosenLayout = mobile;
        }

        // STEP 2: From the chosen layout, select the widget based on orientation.
        // It gracefully falls back to the portrait widget if landscape is null.
        if (orientation == Orientation.landscape) {
          return chosenLayout.landscape ?? chosenLayout.portrait;
        }

        // Default to portrait.
        return chosenLayout.portrait;
      },
    );
  }
}

/// A typedef for the builder function, which provides SizingInformation.
typedef ResponsiveWidgetBuilder = Widget Function(BuildContext context, SizingInformation sizingInformation);

/// A powerful responsive widget that provides detailed sizing and orientation
/// information to its builder.
///
/// Use this when you need to make more complex layout decisions, e.g.,
/// based on orientation or specific widget dimensions.
class ResponsiveBuilder extends StatelessWidget {
  final ResponsiveWidgetBuilder builder;
  final double mobileBreakpoint;
  final double tabletBreakpoint;

  const ResponsiveBuilder({super.key, required this.builder, this.mobileBreakpoint = 600, this.tabletBreakpoint = 1200});

  @override
  Widget build(BuildContext context) {
    // We use both MediaQuery and LayoutBuilder to get a complete picture.
    final mediaQuery = MediaQuery.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizingInfo = SizingInformation(
          orientation: mediaQuery.orientation,
          screenSize: mediaQuery.size,
          localWidgetSize: Size(constraints.maxWidth, constraints.maxHeight),
          formFactor: _getFormFactor(constraints.maxWidth),
        );

        // Pass all the information to the builder function.
        return builder(context, sizingInfo);
      },
    );
  }

  FormFactor _getFormFactor(double width) {
    if (width >= tabletBreakpoint) {
      return FormFactor.Desktop;
    }
    if (width >= mobileBreakpoint) {
      return FormFactor.Tablet;
    }
    return FormFactor.Mobile;
  }
}

/// A simple data class that holds separate widgets for
/// portrait and landscape orientations.
@immutable
class OrientationLayout {
  /// The widget to be displayed in portrait orientation. (Required)
  final Widget portrait;

  /// The widget to be displayed in landscape orientation.
  /// If not provided, the `portrait` widget will be used as a fallback.
  final Widget? landscape;

  const OrientationLayout({required this.portrait, this.landscape});
}
