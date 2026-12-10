import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IgBrandIcon extends StatelessWidget {
  final double size;

  const IgBrandIcon({
    super.key,
    this.size = 36,
  });

  // 定義 IG 經典漸層
  static const LinearGradient igGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [
      Color(0xFF833AB4), // 紫羅蘭
      Color(0xFFC13584), // 洋紅
      Color(0xFFE1306C), // 玫瑰粉
      Color(0xFFFD1D1D), // 亮紅
      Color(0xFFF77737), // 亮橘
      Color(0xFFFCAF45), // 金黃
    ],
  );

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      // srcIn 會保留子元件的形狀，並填入 shader 的漸層顏色
      blendMode: BlendMode.srcIn,
      shaderCallback: (Rect bounds) {
        return igGradient.createShader(bounds);
      },
      child: FaIcon(
        FontAwesomeIcons.instagram,
        size: size,
        // 注意：這裡必須設定為白色（或任意不透明顏色），ShaderMask 才能正確著色
        color: Colors.white,
      ),
    );
  }
}
