class LearningPlanItem {
  final String id;
  final String title;
  final int completed;
  final int total;

  const LearningPlanItem({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
  });
}

class Feed {
  final String greeting;
  final String subtitle;
  final int learnedMinutes;
  final int goalMinutes;

  final String learnedTodayTitle;
  final String myCoursesActionLabel;

  final String learningPromptTitle;
  final String learningPromptActionLabel;

  final String learningPlanTitle;
  final List<LearningPlanItem> learningPlanItems;

  final String meetupTitle;
  final String meetupSubtitle;

  const Feed({
    required this.greeting,
    required this.subtitle,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.learnedTodayTitle,
    required this.myCoursesActionLabel,
    required this.learningPromptTitle,
    required this.learningPromptActionLabel,
    required this.learningPlanTitle,
    required this.learningPlanItems,
    required this.meetupTitle,
    required this.meetupSubtitle,
  });
}
