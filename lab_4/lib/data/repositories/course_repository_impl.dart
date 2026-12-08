import '../../domain/entities/course_overview.dart';
import '../../domain/repositories/course_repository.dart';
import '../models/course_details_model.dart';
import '../services/api_service.dart';

class CourseRepositoryImpl implements CourseRepository {
  final ApiService apiService;

  CourseRepositoryImpl(this.apiService);

  @override
  Future<CourseOverview> getCourseDetails() async {
    final json = await apiService.getCourseDetails();
    final model = CourseDetailsModel.fromJson(json);

    final course = model.course;
    final tabs = course.tabs;
    final actions = model.actions;

    final tabItems = (tabs['items'] as List<dynamic>).map((item) {
      final data = Map<String, dynamic>.from(item as Map);

      return CourseTab(
        id: data['id'] as String,
        label: data['label'] as String,
        selected: data['selected'] as bool,
      );
    }).toList();

    final lessons = course.lessons.map((lesson) {
      return CourseLesson(
        id: lesson.id,
        title: lesson.title,
        duration: lesson.duration,
        durationSeconds: lesson.durationSeconds,
        completed: lesson.completed,
        locked: lesson.locked,
      );
    }).toList();

    final price = Map<String, dynamic>.from(actions['price'] as Map);

    final enroll = Map<String, dynamic>.from(actions['enroll'] as Map);

    return CourseOverview(
      navigationTitle: model.navigation['title'] as String,
      id: course.id,
      title: course.title,
      duration: course.duration,
      lessonCount: course.lessonCount,
      rating: course.rating,
      heroLabel: course.hero['label'] as String,
      tabs: tabItems,
      lessons: lessons,
      description: course.description['text'] as String,
      priceLabel: price['label'] as String,
      enrollLabel: enroll['label'] as String,
      enrollEnabled: enroll['enabled'] as bool,
    );
  }
}
