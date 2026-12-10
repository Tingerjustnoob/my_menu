import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LineBrandIcon extends StatelessWidget {
  final double size;

  const LineBrandIcon({
    super.key,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return FaIcon(
      FontAwesomeIcons.line,
      color: const Color(0xFF06C755), // LINE 官方標準綠色
      size: size,
    );
  }
}
