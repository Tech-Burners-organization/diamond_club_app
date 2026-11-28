import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AssetBackdrop extends StatelessWidget {
  const AssetBackdrop({
    super.key,
    required this.image,
    this.topOpacity = 0.2,
    this.bottomOpacity = 0.6,
    this.gradientStart = 0.0,
  });

  final String image;
  final double topOpacity;
  final double bottomOpacity;

  /// 0.0 = pura image e gradient, 0.4 = image r 40% er niche theke gradient shuru
  final double gradientStart;

  bool get _isNetwork => image.startsWith('http');

  Widget _placeholder() => Container(color: const Color(0xFF3B5F7F));

  Widget _buildImage() {
    if (_isNetwork) {
      return CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.cover,
        memCacheWidth: 1080,
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    }

    return Image.asset(
      image,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final top = Colors.black.withValues(alpha: topOpacity);
    final bottom = Colors.black.withValues(alpha: bottomOpacity);

    return Stack(
      fit: StackFit.expand,
      children: [
        _buildImage(),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientStart > 0 ? [top, top, bottom] : [top, bottom],
              stops: gradientStart > 0 ? [0.0, gradientStart, 1.0] : null,
            ),
          ),
        ),
      ],
    );
  }
}