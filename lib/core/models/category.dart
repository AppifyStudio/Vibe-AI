import 'video_template.dart';

class Category {
  final String id;
  final String name;
  final List<VideoTemplate> templates;

  Category({
    required this.id,
    required this.name,
    required this.templates,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      templates: (json['templates'] as List<dynamic>)
          .map((e) => VideoTemplate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'templates': templates.map((e) => e.toJson()).toList(),
    };
  }
}
