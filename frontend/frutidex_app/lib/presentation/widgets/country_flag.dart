import 'package:flutter/material.dart';

// Codex (OpenAI) helped bundle and display country flags offline.
class CountryFlag extends StatelessWidget {
  final String code;
  final double width;
  const CountryFlag(this.code, {super.key, this.width = 26});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        height: width * .75,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: Image.asset(
            'assets/flags/${code.toLowerCase()}.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, trace) =>
                Icon(Icons.public_rounded, size: width * .75),
          ),
        ),
      ),
    );
  }
}
