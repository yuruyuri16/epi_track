import 'package:flutter/material.dart';

/// {@template app_button}
/// Button with text displayed in the application.
/// {@endtemplate}
class AppButton extends StatelessWidget {
  /// {@macro app_button}
  const AppButton._({
    required this.child,
    this.onPressed,
    super.key,
  });

  ///
  const AppButton.secondary({
    required Widget child,
    VoidCallback? onPressed,
    Key? key,
  }) : this._(
         key: key,
         child: child,
         onPressed: onPressed,
       );

  /// The widget to display as the button's child.
  final Widget child;

  /// The callback to be called when the button is pressed.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: child);
  }
}
