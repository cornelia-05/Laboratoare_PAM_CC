class FeedModel {
  final Map<String, dynamic> header;
  final Map<String, dynamic> learnedToday;
  final Map<String, dynamic> myCourses;
  final Map<String, dynamic> learningPrompt;
  final Map<String, dynamic> learningPlan;
  final Map<String, dynamic> meetup;

  FeedModel({
    required this.header,
    required this.learnedToday,
    required this.myCourses,
    required this.learningPrompt,
    required this.learningPlan,
    required this.meetup,
  });

  factory FeedModel.fromJson(Map<String, dynamic> json) {
    return FeedModel(
      header: Map<String, dynamic>.from(json['header']),
      learnedToday: Map<String, dynamic>.from(json['learnedToday']),
      myCourses: Map<String, dynamic>.from(json['myCourses']),
      learningPrompt: Map<String, dynamic>.from(json['learningPrompt']),
      learningPlan: Map<String, dynamic>.from(json['learningPlan']),
      meetup: Map<String, dynamic>.from(json['meetup']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'header': header,
      'learnedToday': learnedToday,
      'myCourses': myCourses,
      'learningPrompt': learningPrompt,
      'learningPlan': learningPlan,
      'meetup': meetup,
    };
  }
}
