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

  /// API'den gelen düz template listesini kategorilere gruplar
  static List<Category> fromTemplateList(List<VideoTemplate> templates) {
    final Map<String, List<VideoTemplate>> grouped = {};
    for (final t in templates) {
      grouped.putIfAbsent(t.category, () => []).add(t);
    }
    return grouped.entries.map((e) => Category(
      id: e.key.toLowerCase(),
      name: e.key,
      templates: e.value..sort((a, b) => b.score.compareTo(a.score)),
    )).toList();
  }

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
