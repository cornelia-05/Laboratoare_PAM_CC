import '../../domain/entities/feed.dart';
import '../../domain/repositories/feed_repository.dart';
import '../models/feed_model.dart';
import '../services/api_service.dart';

class FeedRepositoryImpl implements FeedRepository {
  final ApiService apiService;

  FeedRepositoryImpl(this.apiService);

  @override
  Future<Feed> getFeed() async {
    final json = await apiService.getFeed();
    final model = FeedModel.fromJson(json);

    final header = model.header;
    final learned = model.learnedToday;
    final myCourses = model.myCourses;
    final prompt = model.learningPrompt;
    final plan = model.learningPlan;
    final meetup = model.meetup;

    final items = (plan['items'] as List<dynamic>).map((item) {
      final data = item as Map<String, dynamic>;

      return LearningPlanItem(
        id: data['id'] as String,
        title: data['title'] as String,
        completed: data['completed'] as int,
        total: data['total'] as int,
      );
    }).toList();

    return Feed(
      greeting: header['greeting'] as String,
      subtitle: header['subtitle'] as String,
      learnedMinutes: learned['learnedMinutes'] as int,
      goalMinutes: learned['goalMinutes'] as int,
      learnedTodayTitle: learned['title'] as String,
      myCoursesActionLabel: myCourses['actionLabel'] as String,
      learningPromptTitle: prompt['title'] as String,
      learningPromptActionLabel: prompt['actionLabel'] as String,
      learningPlanTitle: plan['title'] as String,
      learningPlanItems: items,
      meetupTitle: meetup['title'] as String,
      meetupSubtitle: meetup['subtitle'] as String,
    );
  }
}
