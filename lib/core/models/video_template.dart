class VideoTemplate {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final int tokenCost;
  final String categoryId;

  VideoTemplate({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.tokenCost,
    required this.categoryId,
  });

  factory VideoTemplate.fromJson(Map<String, dynamic> json) {
    return VideoTemplate(
      id: json['id'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      videoUrl: json['videoUrl'] as String,
      tokenCost: json['tokenCost'] as int,
      categoryId: json['categoryId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'tokenCost': tokenCost,
      'categoryId': categoryId,
    };
  }
}
