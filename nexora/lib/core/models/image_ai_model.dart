enum ImageAiStep { original, backgroundRemoved, studioEnhanced, formattedCrop }

class ImageAiResult {
  final String originalImageUrl;
  final String backgroundRemovedUrl;
  final String enhancedImageUrl;
  final String studioShadowUrl;
  final double brightness;
  final double contrast;
  final String aspectRatio;
  final bool isProcessed;

  const ImageAiResult({
    required this.originalImageUrl,
    required this.backgroundRemovedUrl,
    required this.enhancedImageUrl,
    required this.studioShadowUrl,
    this.brightness = 1.0,
    this.contrast = 1.0,
    this.aspectRatio = '1:1',
    this.isProcessed = false,
  });

  ImageAiResult copyWith({
    String? originalImageUrl,
    String? backgroundRemovedUrl,
    String? enhancedImageUrl,
    String? studioShadowUrl,
    double? brightness,
    double? contrast,
    String? aspectRatio,
    bool? isProcessed,
  }) {
    return ImageAiResult(
      originalImageUrl: originalImageUrl ?? this.originalImageUrl,
      backgroundRemovedUrl: backgroundRemovedUrl ?? this.backgroundRemovedUrl,
      enhancedImageUrl: enhancedImageUrl ?? this.enhancedImageUrl,
      studioShadowUrl: studioShadowUrl ?? this.studioShadowUrl,
      brightness: brightness ?? this.brightness,
      contrast: contrast ?? this.contrast,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      isProcessed: isProcessed ?? this.isProcessed,
    );
  }
}
