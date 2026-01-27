import '../../core/base/base_viewmodel.dart';

class HistoryViewModel extends BaseViewModel {
  List<GeneratedVideo> _generatedVideos = [];

  List<GeneratedVideo> get generatedVideos => _generatedVideos;

  void init() {
    loadHistory();
  }

  void loadHistory() {
    setLoading(true);
    // Mock data - in real app, load from storage or API
    Future.delayed(const Duration(milliseconds: 500), () {
      _generatedVideos = [
        GeneratedVideo(
          id: '1',
          title: 'Victory Dance Hit',
          thumbnailUrl: 'https://picsum.photos/seed/gen1/400/600',
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          status: VideoStatus.completed,
        ),
        GeneratedVideo(
          id: '2',
          title: 'Cloud Flying',
          thumbnailUrl: 'https://picsum.photos/seed/gen2/400/600',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          status: VideoStatus.completed,
        ),
        GeneratedVideo(
          id: '3',
          title: 'Snowglobe Magic',
          thumbnailUrl: 'https://picsum.photos/seed/gen3/400/600',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          status: VideoStatus.processing,
        ),
      ];
      setLoading(false);
    });
  }

  void deleteVideo(String id) {
    _generatedVideos.removeWhere((video) => video.id == id);
    notifyListeners();
  }
}

class GeneratedVideo {
  final String id;
  final String title;
  final String thumbnailUrl;
  final DateTime createdAt;
  final VideoStatus status;

  GeneratedVideo({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.createdAt,
    required this.status,
  });
}

enum VideoStatus {
  processing,
  completed,
  failed,
}
