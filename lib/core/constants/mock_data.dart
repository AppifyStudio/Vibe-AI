import '../models/category.dart';
import '../models/video_template.dart';

class MockData {
  static List<Category> getCategories() {
    return [
      Category(
        id: 'trending',
        name: 'Trend',
        templates: [
          VideoTemplate(
            id: 't1',
            title: 'Çığlık Maskesi',
            thumbnailUrl: 'https://picsum.photos/seed/scream/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't2',
            title: 'Bulutlarda Uçuş',
            thumbnailUrl: 'https://picsum.photos/seed/cloud/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't3',
            title: 'Viral Dans Trendi',
            thumbnailUrl: 'https://picsum.photos/seed/viral/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't4',
            title: 'Sihirli An',
            thumbnailUrl: 'https://picsum.photos/seed/magic/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'trending',
          ),
        ],
      ),
      Category(
        id: 'dance',
        name: 'Dans',
        templates: [
          VideoTemplate(
            id: 'd1',
            title: 'Zafer Dansı',
            thumbnailUrl: 'https://picsum.photos/seed/victory/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd2',
            title: 'Groovy Sallanış',
            thumbnailUrl: 'https://picsum.photos/seed/groovy/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd3',
            title: 'Vroom Vroom Adım',
            thumbnailUrl: 'https://picsum.photos/seed/vroom/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd4',
            title: 'Hip Hop Havası',
            thumbnailUrl: 'https://picsum.photos/seed/hiphop/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'dance',
          ),
        ],
      ),
      Category(
        id: 'winter',
        name: 'Kış',
        templates: [
          VideoTemplate(
            id: 'w1',
            title: 'Kardan Adam',
            thumbnailUrl: 'https://picsum.photos/seed/snowman/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w2',
            title: 'Kar Küresi',
            thumbnailUrl: 'https://picsum.photos/seed/snowglobe/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w3',
            title: 'Pamuk Kardan Adam',
            thumbnailUrl: 'https://picsum.photos/seed/fluffy/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w4',
            title: 'Kış Masalı',
            thumbnailUrl: 'https://picsum.photos/seed/wonder/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'winter',
          ),
        ],
      ),
      Category(
        id: 'celebrations',
        name: 'Kutlamalar',
        templates: [
          VideoTemplate(
            id: 'c1',
            title: 'Parti Zamanı',
            thumbnailUrl: 'https://picsum.photos/seed/party/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c2',
            title: 'Doğum Günü Patlaması',
            thumbnailUrl: 'https://picsum.photos/seed/birthday/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c3',
            title: 'Yeni Yıl Havası',
            thumbnailUrl: 'https://picsum.photos/seed/newyear/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c4',
            title: 'Konfeti Yağmuru',
            thumbnailUrl: 'https://picsum.photos/seed/confetti/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 250,
            categoryId: 'celebrations',
          ),
        ],
      ),
    ];
  }
}
