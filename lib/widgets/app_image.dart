import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// URL (http...) hole network, na hole asset image
class AppImage extends StatelessWidget {
  const AppImage(this.image, {super.key, this.fit = BoxFit.cover});

  final String image;
  final BoxFit fit;

  Widget _placeholder() => Container(color: const Color(0xFFDDE3EA));

  @override
  Widget build(BuildContext context) {
    if (image.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: image,
        fit: fit,
        memCacheWidth: 1080,
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    }

    return Image.asset(
      image,
      fit: fit,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }
}