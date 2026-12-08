import '../entities/course_overview.dart';
import '../repositories/course_repository.dart';

class GetCourseDetails {
  final CourseRepository repository;

  GetCourseDetails(this.repository);

  Future<CourseOverview> call() {
    return repository.getCourseDetails();
  }
}
