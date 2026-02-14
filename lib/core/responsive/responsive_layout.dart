import 'package:flutter/material.dart';

import 'breakpoints.dart';
import 'device_type.dart';

/// A widget that builds different layouts for phones and tablets
/// based on the available screen width.
///
/// Usage:
/// ```dart
/// ResponsiveLayout(
///   phone: (context) => PhoneHomeLayout(),
///   tablet: (context) => TabletHomeLayout(),
/// )
/// ```
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.phone,
    required this.tablet,
  });

  final WidgetBuilder phone;
  final WidgetBuilder tablet;

  /// Returns the [DeviceType] based on the shortest side of the screen.
  /// Using shortest side ensures consistent classification regardless
  /// of orientation.
  static DeviceType deviceTypeOf(BuildContext context) {
    final shortestSide = MediaQuery.sizeOf(context).shortestSide;
    if (shortestSide >= Breakpoints.tablet) {
      return DeviceType.tablet;
    }
    return DeviceType.phone;
  }

  static bool isPhone(BuildContext context) =>
      deviceTypeOf(context) == DeviceType.phone;

  static bool isTablet(BuildContext context) =>
      deviceTypeOf(context) == DeviceType.tablet;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (MediaQuery.sizeOf(context).shortestSide >= Breakpoints.tablet) {
          return tablet(context);
        }
        return phone(context);
      },
    );
  }
}
