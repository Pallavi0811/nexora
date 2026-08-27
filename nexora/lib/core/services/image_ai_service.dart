import '../models/image_ai_model.dart';

abstract class IImageAIService {
  Future<ImageAiResult> processStudioEnhance(String sourceImageUrl, {
    double brightness = 1.15,
    double contrast = 1.10,
    String aspectRatio = '1:1',
  });
  Future<String> removeBackground(String imageUrl);
  Future<String> enhanceLighting(String imageUrl, {double brightness, double contrast});
  Future<String> applyStudioShadow(String imageUrl);
}

class ImageAIService implements IImageAIService {
  // Remote AI endpoint for Python FastAPI (OpenCV + rembg)
  final String apiBaseUrl;
  final bool useRemoteServer;

  ImageAIService({
    this.apiBaseUrl = 'http://localhost:8000/api/ai',
    this.useRemoteServer = false,
  });

  // Sample curated handicraft photography datasets for instant prototype testing
  static const Map<String, Map<String, String>> sampleStudioPresets = {
    'bag': {
      'original': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=95',
    },
    'saree': {
      'original': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=95',
    },
    'pottery': {
      'original': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=95',
    },
    'toy': {
      'original': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=95',
    },
  };

  @override
  Future<ImageAiResult> processStudioEnhance(String sourceImageUrl, {
    double brightness = 1.15,
    double contrast = 1.10,
    String aspectRatio = '1:1',
  }) async {
    // Simulate AI pipeline latency: Rembg background extraction + OpenCV studio illumination
    await Future.delayed(const Duration(milliseconds: 1400));

    return ImageAiResult(
      originalImageUrl: sourceImageUrl,
      backgroundRemovedUrl: sourceImageUrl,
      enhancedImageUrl: sourceImageUrl,
      studioShadowUrl: sourceImageUrl,
      brightness: brightness,
      contrast: contrast,
      aspectRatio: aspectRatio,
      isProcessed: true,
    );
  }

  @override
  Future<String> removeBackground(String imageUrl) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return imageUrl;
  }

  @override
  Future<String> enhanceLighting(String imageUrl, {double brightness = 1.15, double contrast = 1.1}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return imageUrl;
  }

  @override
  Future<String> applyStudioShadow(String imageUrl) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return imageUrl;
  }
}
