import '../models/category.dart';
import '../models/video_template.dart';

class MockData {
  static List<Category> getCategories() {
    return [
      Category(
        id: 'trending',
        name: 'Trending',
        templates: [
          VideoTemplate(
            id: 't1',
            title: 'Scream Mask Terror',
            thumbnailUrl: 'https://picsum.photos/seed/scream/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't2',
            title: 'Cloud Flying',
            thumbnailUrl: 'https://picsum.photos/seed/cloud/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't3',
            title: 'Viral Dance Trend',
            thumbnailUrl: 'https://picsum.photos/seed/viral/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'trending',
          ),
          VideoTemplate(
            id: 't4',
            title: 'Magic Moment',
            thumbnailUrl: 'https://picsum.photos/seed/magic/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'trending',
          ),
        ],
      ),
      Category(
        id: 'dance',
        name: 'Dance',
        templates: [
          VideoTemplate(
            id: 'd1',
            title: 'Victory Dance Hit',
            thumbnailUrl: 'https://picsum.photos/seed/victory/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd2',
            title: 'Groovy Shake',
            thumbnailUrl: 'https://picsum.photos/seed/groovy/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd3',
            title: 'Vroom Vroom Step',
            thumbnailUrl: 'https://picsum.photos/seed/vroom/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'dance',
          ),
          VideoTemplate(
            id: 'd4',
            title: 'Hip Hop Vibes',
            thumbnailUrl: 'https://picsum.photos/seed/hiphop/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'dance',
          ),
        ],
      ),
      Category(
        id: 'winter',
        name: 'Winter',
        templates: [
          VideoTemplate(
            id: 'w1',
            title: 'Meet Snowman',
            thumbnailUrl: 'https://picsum.photos/seed/snowman/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w2',
            title: 'Snowglobe',
            thumbnailUrl: 'https://picsum.photos/seed/snowglobe/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w3',
            title: 'Fluffy Snowman World',
            thumbnailUrl: 'https://picsum.photos/seed/fluffy/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'winter',
          ),
          VideoTemplate(
            id: 'w4',
            title: 'Winter Wonderland',
            thumbnailUrl: 'https://picsum.photos/seed/wonder/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'winter',
          ),
        ],
      ),
      Category(
        id: 'celebrations',
        name: 'Celebrations',
        templates: [
          VideoTemplate(
            id: 'c1',
            title: 'Party Time',
            thumbnailUrl: 'https://picsum.photos/seed/party/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c2',
            title: 'Birthday Blast',
            thumbnailUrl: 'https://picsum.photos/seed/birthday/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c3',
            title: 'New Year Vibes',
            thumbnailUrl: 'https://picsum.photos/seed/newyear/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'celebrations',
          ),
          VideoTemplate(
            id: 'c4',
            title: 'Confetti Rain',
            thumbnailUrl: 'https://picsum.photos/seed/confetti/400/600',
            videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            tokenCost: 150,
            categoryId: 'celebrations',
          ),
        ],
      ),
    ];
  }
}
