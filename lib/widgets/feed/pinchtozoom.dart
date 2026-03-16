import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PinchToZoomImage extends StatefulWidget {
  final String imageUrl;
  const PinchToZoomImage({super.key, required this.imageUrl});

  @override
  State<PinchToZoomImage> createState() => _PinchToZoomImageState();
}

class _PinchToZoomImageState extends State<PinchToZoomImage>
    with SingleTickerProviderStateMixin {
  OverlayEntry? _overlayEntry;

  Matrix4 _matrix = Matrix4.identity();
  Offset _normalizedOffset = Offset.zero;
  double _previousScale = 1.0;

  late AnimationController _animController;
  late Animation<Matrix4> _resetAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..addListener(() {
        _matrix = _resetAnimation.value;
        _overlayEntry?.markNeedsBuild();
      });
  }

  @override
  void dispose() {
    _animController.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _showOverlay(BuildContext context) {
    if (_overlayEntry != null) return;

    final renderBox = context.findRenderObject() as RenderBox;
    final imageOffset = renderBox.localToGlobal(Offset.zero);
    final imageSize = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (_) => _ZoomOverlay(
        imageUrl: widget.imageUrl,
        imageOffset: imageOffset,
        imageSize: imageSize,
        matrix: _matrix,
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _matrix = Matrix4.identity();
    _normalizedOffset = Offset.zero;
    _previousScale = 1.0;
  }

  void _animateReset() {
    final begin = _matrix;
    final end = Matrix4.identity();

    _resetAnimation = Matrix4Tween(begin: begin, end: end).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );

    _animController.forward(from: 0).whenComplete(_removeOverlay);
  }

  void _onScaleStart(ScaleStartDetails details) {
    if (details.pointerCount < 2) return;
    _previousScale = 1.0;
    _normalizedOffset = details.focalPoint;
    _showOverlay(context);
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (_overlayEntry == null) return;

    final double scaleDelta = details.scale / _previousScale;
    _previousScale = details.scale;

    final focalPoint = details.focalPoint;

    _matrix = Matrix4.identity()
      ..translate(focalPoint.dx, focalPoint.dy)
      ..scale(scaleDelta)
      ..translate(-focalPoint.dx, -focalPoint.dy)
      ..multiply(_matrix);

    final currentScale = _matrix.getMaxScaleOnAxis();
    if (currentScale < 1.0) {
      _matrix = Matrix4.identity();
    }

    _overlayEntry?.markNeedsBuild();
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (_overlayEntry == null) return;

    final currentScale = _matrix.getMaxScaleOnAxis();
    if (currentScale <= 1.05) {
      _removeOverlay();
    } else {
      _animateReset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _ZoomOverlay extends StatelessWidget {
  final String imageUrl;
  final Offset imageOffset;
  final Size imageSize;
  final Matrix4 matrix;

  const _ZoomOverlay({
    required this.imageUrl,
    required this.imageOffset,
    required this.imageSize,
    required this.matrix,
  });

  @override
  Widget build(BuildContext context) {
    final scale = matrix.getMaxScaleOnAxis().clamp(1.0, 4.0);
    final opacity = ((scale - 1.0) / 1.5).clamp(0.0, 0.85);

    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: opacity,
              duration: Duration.zero,
              child: const ColoredBox(color: Colors.black),
            ),
          ),
        ),

        Positioned.fill(
          child: Transform(
            transform: matrix,
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(
                  left: imageOffset.dx,
                  top: imageOffset.dy,
                ),
                child: SizedBox(
                  width: imageSize.width,
                  height: imageSize.height,
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}