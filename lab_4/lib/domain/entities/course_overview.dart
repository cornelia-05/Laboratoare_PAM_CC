class CourseLesson {
  final String id;
  final String title;
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;

  const CourseLesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
  });
}

class CourseTab {
  final String id;
  final String label;
  final bool selected;

  const CourseTab({
    required this.id,
    required this.label,
    required this.selected,
  });
}

class CourseOverview {
  final String navigationTitle;
  final String id;
  final String title;
  final String duration;
  final int lessonCount;
  final double rating;
  final String heroLabel;
  final List<CourseTab> tabs;
  final List<CourseLesson> lessons;
  final String description;
  final String priceLabel;
  final String enrollLabel;
  final bool enrollEnabled;

  const CourseOverview({
    required this.navigationTitle,
    required this.id,
    required this.title,
    required this.duration,
    required this.lessonCount,
    required this.rating,
    required this.heroLabel,
    required this.tabs,
    required this.lessons,
    required this.description,
    required this.priceLabel,
    required this.enrollLabel,
    required this.enrollEnabled,
  });
}
