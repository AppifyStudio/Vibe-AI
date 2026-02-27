class GeneratedVideo {
  final String id;
  final String videoUrl;
  final String inputImageId;
  final String? prompt;
  final String? templateName;
  final bool isFavorite;
  final DateTime createdAt;

  // Backward-compatible getters
  String get title => templateName ?? 'Video';
  String get thumbnailUrl => videoUrl;

  GeneratedVideo({
    required this.id,
    required this.videoUrl,
    this.inputImageId = '',
    this.prompt,
    this.templateName,
    this.isFavorite = false,
    required this.createdAt,
  });

  factory GeneratedVideo.fromJson(Map<String, dynamic> json) {
    return GeneratedVideo(
      id: json['id']?.toString() ?? '',
      videoUrl: json['video_url']?.toString() ?? '',
      inputImageId: json['input_image_id']?.toString() ?? '',
      prompt: json['prompt']?.toString(),
      templateName: json['template_name']?.toString(),
      isFavorite: json['is_favorite'] == true,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
