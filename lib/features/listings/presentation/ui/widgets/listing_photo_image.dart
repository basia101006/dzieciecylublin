import 'dart:convert';

import 'package:flutter/material.dart';

/// Renders a listing photo from either a remote URL or a preview data URI.
class ListingPhotoImage extends StatelessWidget {
  const ListingPhotoImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    if (url.startsWith('data:image')) {
      final commaIndex = url.indexOf(',');
      if (commaIndex == -1) {
        return _PhotoPlaceholder(width: width, height: height);
      }
      try {
        final bytes = base64Decode(url.substring(commaIndex + 1));
        return Image.memory(
          bytes,
          fit: fit,
          width: width,
          height: height,
          gaplessPlayback: true,
        );
      } catch (_) {
        return _PhotoPlaceholder(width: width, height: height);
      }
    }

    return Image.network(
      url,
      fit: fit,
      width: width,
      height: height,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) =>
          _PhotoPlaceholder(width: width, height: height),
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : _PhotoPlaceholder(width: width, height: height),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(Icons.image_outlined, color: Colors.grey.shade500, size: 28),
    );
  }
}
