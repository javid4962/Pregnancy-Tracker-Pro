import 'package:flutter/material.dart';

class PreviewScreen extends StatefulWidget {
  final String imagePath;

  const PreviewScreen({super.key, required this.imagePath});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  final TransformationController _transformationController = TransformationController();

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _handleDoubleTap(Offset position) {
    final matrix = _transformationController.value;
    final isZoomed = matrix != Matrix4.identity();

    if (isZoomed) {
      _transformationController.value = Matrix4.identity();
    } else {
      final zoom = 3.0;
      final x = -position.dx * (zoom - 1);
      final y = -position.dy * (zoom - 1);
      _transformationController.value = Matrix4.identity()
        ..translate(x, y)
        ..scale(zoom);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          GestureDetector(
            onDoubleTapDown: (details) => _handleDoubleTap(details.localPosition),
            child: InteractiveViewer(
              transformationController: _transformationController,
              panEnabled: true,
              scaleEnabled: true,
              minScale: 1,
              maxScale: 5,
              boundaryMargin: const EdgeInsets.all(80),
              clipBehavior: Clip.none,
              child: Hero(
                tag: widget.imagePath,
                child: Image.asset(
                  widget.imagePath,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                if (details.delta.dy > 20) {
                  Navigator.pop(context);
                }
              },
              behavior: HitTestBehavior.translucent,
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
