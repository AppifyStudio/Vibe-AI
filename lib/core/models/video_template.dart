class VideoTemplate {
  final String id;
  final String name;
  final String category;
  final String templateId;
  final String previewUrl;
  final String? previewGifUrl;
  final String? previewVideoUrl;
  final String? audioUrl;
  final String? prompt;
  final String? marker;
  final String? effectType;
  final double? duration;
  final int? templateType;
  final String? templateModel;
  final int videoBaseCost;
  final int fixedCost;
  final bool isPaid;
  final int score;
  final int? thumbnailWidth;
  final int? thumbnailHeight;
  final List<int> supportedDurations;

  // Backward-compatible getters (View'lar değişmeden çalışsın)
  String get title => name;
  String get thumbnailUrl => previewUrl;
  String get videoUrl => previewVideoUrl ?? previewUrl;
  int get tokenCost {
    // API'den gelen değer ham API kredisi olabilir
    // Minimum app token maliyeti 200 (5s, 540p)
    final raw = videoBaseCost > 0 ? videoBaseCost : fixedCost;
    return raw < 200 ? 200 : raw;
  }

  String get categoryId => category;

  VideoTemplate({
    required this.id,
    required this.name,
    required this.category,
    required this.templateId,
    required this.previewUrl,
    this.previewGifUrl,
    this.previewVideoUrl,
    this.audioUrl,
    this.prompt,
    this.marker,
    this.effectType,
    this.duration,
    this.templateType,
    this.templateModel,
    this.videoBaseCost = 0,
    this.fixedCost = 0,
    this.isPaid = false,
    this.score = 0,
    this.thumbnailWidth,
    this.thumbnailHeight,
    this.supportedDurations = const [5, 8],
  });

  factory VideoTemplate.fromJson(Map<String, dynamic> json) {
    return VideoTemplate(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      templateId: json['template_id']?.toString() ?? '',
      previewUrl: json['preview_url']?.toString() ?? '',
      previewGifUrl: json['preview_gif_url']?.toString(),
      previewVideoUrl: json['preview_video_url']?.toString(),
      audioUrl: json['audio_url']?.toString(),
      prompt: json['prompt']?.toString(),
      marker: json['marker']?.toString(),
      effectType: json['effect_type']?.toString(),
      duration: (json['duration'] as num?)?.toDouble(),
      templateType: (json['template_type'] as num?)?.toInt(),
      templateModel: json['template_model']?.toString(),
      videoBaseCost: (json['video_base_cost'] as num?)?.toInt() ?? 0,
      fixedCost: (json['fixed_cost'] as num?)?.toInt() ?? 0,
      isPaid: json['is_paid'] == true,
      score: (json['score'] as num?)?.toInt() ?? 0,
      thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
      thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
      supportedDurations: _parseSupportedDurations(json['supported_durations']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'template_id': templateId,
      'preview_url': previewUrl,
      'preview_gif_url': previewGifUrl,
      'preview_video_url': previewVideoUrl,
      'audio_url': audioUrl,
      'prompt': prompt,
      'marker': marker,
      'effect_type': effectType,
      'duration': duration,
      'template_type': templateType,
      'template_model': templateModel,
      'video_base_cost': videoBaseCost,
      'fixed_cost': fixedCost,
      'is_paid': isPaid,
      'score': score,
      'thumbnail_width': thumbnailWidth,
      'thumbnail_height': thumbnailHeight,
      'supported_durations': supportedDurations.join(','),
    };
  }

  /// "5,8" veya "5" formatındaki string'i tamsayı listesine çevirir.
  static List<int> _parseSupportedDurations(dynamic value) {
    if (value == null || value.toString().isEmpty) return [5, 8];
    return value
        .toString()
        .split(',')
        .map((s) => int.tryParse(s.trim()))
        .where((v) => v != null)
        .cast<int>()
        .toList();
  }
}
