import '../entities/course_overview.dart';

abstract class CourseRepository {
  Future<CourseOverview> getCourseDetails();
}
