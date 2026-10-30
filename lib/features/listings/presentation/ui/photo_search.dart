import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../l10n/l10n.dart';
import '../../models/listing_color_matcher.dart';

/// Lets the user choose between the camera and the gallery before picking a
/// photo for the search.
Future<ImageSource?> showPhotoSourceSheet(BuildContext context) {
  final l10n = context.l10n;

  return showModalBottomSheet<ImageSource>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.sellPhotoSourceTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: Text(l10n.sellPhotoTakePhoto),
            onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.sellPhotoChooseGallery),
            onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

/// Approximates visual search with the dominant color of the photo mapped to
/// the nearest listing color. Returns null when the image cannot be decoded.
Future<String?> photoDominantColorKey(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes, targetWidth: 48);
  try {
    final frame = await codec.getNextFrame();
    final image = frame.image;
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (data == null) return null;

      final pixels = data.buffer.asUint8List();
      var red = 0;
      var green = 0;
      var blue = 0;
      var count = 0;

      for (var i = 0; i + 3 < pixels.length; i += 4) {
        // Ignore transparent pixels so the background does not skew the result.
        if (pixels[i + 3] < 128) continue;
        red += pixels[i];
        green += pixels[i + 1];
        blue += pixels[i + 2];
        count++;
      }

      if (count == 0) return null;
      return nearestListingColorKey(red ~/ count, green ~/ count, blue ~/ count);
    } finally {
      image.dispose();
    }
  } finally {
    codec.dispose();
  }
}
