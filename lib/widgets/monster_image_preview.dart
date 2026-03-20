import 'dart:io';

import 'package:flutter/material.dart';

import '../config/pokemon_palette.dart';
import '../services/api_service.dart';

class MonsterImagePreview extends StatelessWidget {
  const MonsterImagePreview({
    super.key,
    this.selectedImage,
    this.pictureUrl,
    this.height = 220,
  });

  final File? selectedImage;
  final String? pictureUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    final resolvedUrl = ApiService.resolveImageUrl(pictureUrl);
    final borderRadius = BorderRadius.circular(18);

    Widget child;
    if (selectedImage != null) {
      child = ClipRRect(
        borderRadius: borderRadius,
        child: Image.file(
          selectedImage!,
          width: double.infinity,
          height: height,
          fit: BoxFit.cover,
        ),
      );
    } else if (resolvedUrl != null) {
      child = ClipRRect(
        borderRadius: borderRadius,
        child: Image.network(
          resolvedUrl,
          width: double.infinity,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const _EmptyImageState(),
        ),
      );
    } else {
      child = const _EmptyImageState();
    }

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: Colors.white,
        border: Border.all(
          color: PokemonPalette.borderBlue.withAlpha(140),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: PokemonPalette.blue.withAlpha(55),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _EmptyImageState extends StatelessWidget {
  const _EmptyImageState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.image_not_supported_outlined,
              size: 40,
              color: PokemonPalette.blue,
            ),
            SizedBox(height: 8),
            Text(
              'No image selected',
              style: TextStyle(color: PokemonPalette.ink),
            ),
          ],
        ),
      ),
    );
  }
}
