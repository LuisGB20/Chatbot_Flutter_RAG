import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SpinKitThreeBounce(
          color: colors.secondary,
          size: 18,
        ),
        const SizedBox(width: 10),
        Text(
          "Pensando...",
          style: TextStyle(color: colors.onBackground),
        ),
      ],
    );
  }
}
