import 'dart:math';
import 'package:flutter/material.dart';

class DiamondGrid extends StatelessWidget {
  final List<String> imagePaths;

  const DiamondGrid({super.key, required this.imagePaths})
      : assert(imagePaths.length == 4, 'DiamondGrid requires exactly 4 image paths');

  Widget _buildImage(String path) {
    final isNetwork = path.startsWith('http');
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 120,
        height: 120,
        child: isNetwork
            ? Image.network(
                path,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(),
              )
            : Image.asset(
                path,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(),
              ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey[300],
      child: const Icon(Icons.image, color: Colors.grey, size: 40),
    );
  }

  Widget _rotatedImage(String path) {
    return Transform.rotate(
      angle: -pi / 4,
      child: _buildImage(path),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 280,
      child: Transform.rotate(
        angle: pi / 4,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Row 1: top image centered
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_rotatedImage(imagePaths[0])],
              ),
              // Row 2: left and right images
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _rotatedImage(imagePaths[1]),
                  _rotatedImage(imagePaths[2]),
                ],
              ),
              // Row 3: bottom image centered
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_rotatedImage(imagePaths[3])],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
