import 'package:flutter/material.dart';

/// لوجو دوانو اللي في الصورة، بيتعرض في كل حتة في التطبيق.
///
/// اللوجو خلفيته بيضا، فبنحطه جوه مربع أبيض مدور (زي شيت الهوية)
/// عشان يبان مظبوط في الوضع النهاري والليلي.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64, this.tile = true});

  final double size;

  /// true يعني اللوجو جوه مربع أبيض مدور.
  final bool tile;

  @override
  Widget build(BuildContext context) {
    final Widget image = Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
    );

    if (!tile) {
      return image;
    }

    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.06),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.24),
      ),
      child: image,
    );
  }
}
