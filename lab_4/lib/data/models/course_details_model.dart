class CourseDetailsModel {
  final Map<String, dynamic> navigation;
  final CourseModel course;
  final Map<String, dynamic> actions;
  final Map<String, dynamic> uiIcons;

  CourseDetailsModel({
    required this.navigation,
    required this.course,
    required this.actions,
    required this.uiIcons,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      navigation: Map<String, dynamic>.from(json['navigation']),
      course: CourseModel.fromJson(Map<String, dynamic>.from(json['course'])),
      actions: Map<String, dynamic>.from(json['actions']),
      uiIcons: Map<String, dynamic>.from(json['uiIcons']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'navigation': navigation,
      'course': course.toJson(),
      'actions': actions,
      'uiIcons': uiIcons,
    };
  }
}

class CourseModel {
  final String id;
  final String title;
  final String duration;
  final int durationMinutes;
  final int lessonCount;
  final double rating;
  final Map<String, dynamic> hero;
  final Map<String, dynamic> tabs;
  final List<LessonModel> lessons;
  final Map<String, dynamic> description;

  CourseModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationMinutes,
    required this.lessonCount,
    required this.rating,
    required this.hero,
    required this.tabs,
    required this.lessons,
    required this.description,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      durationMinutes: json['durationMinutes'] as int,
      lessonCount: json['lessonCount'] as int,
      rating: (json['rating'] as num).toDouble(),
      hero: Map<String, dynamic>.from(json['hero']),
      tabs: Map<String, dynamic>.from(json['tabs']),
      lessons: (json['lessons'] as List)
          .map(
            (lesson) => LessonModel.fromJson(Map<String, dynamic>.from(lesson)),
          )
          .toList(),
      description: Map<String, dynamic>.from(json['description']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'durationMinutes': durationMinutes,
      'lessonCount': lessonCount,
      'rating': rating,
      'hero': hero,
      'tabs': tabs,
      'lessons': lessons.map((lesson) => lesson.toJson()).toList(),
      'description': description,
    };
  }
}

class LessonModel {
  final String id;
  final String title;
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;
  final String playIconUrl;
  final String arrowIconUrl;

  LessonModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
    required this.playIconUrl,
    required this.arrowIconUrl,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      durationSeconds: json['durationSeconds'] as int,
      completed: json['completed'] as bool,
      locked: json['locked'] as bool,
      playIconUrl: json['playIconUrl'] as String,
      arrowIconUrl: json['arrowIconUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'durationSeconds': durationSeconds,
      'completed': completed,
      'locked': locked,
      'playIconUrl': playIconUrl,
      'arrowIconUrl': arrowIconUrl,
    };
  }
}
