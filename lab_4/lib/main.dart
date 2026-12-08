import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/cubit/course_cubit.dart';
import 'data/services/course_service.dart';
import 'presentation/screens/feed_test_screen.dart';
import 'data/services/api_service.dart';
import 'data/repositories/course_repository_impl.dart';
import 'domain/usecases/get_course_details.dart';

void main() {
  runApp(const LearningApp());
}

class LearningApp extends StatelessWidget {
  const LearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CourseCubit(GetCourseDetails(CourseRepositoryImpl(ApiService())))
            ..loadCourses(),
      child: MaterialApp(
        title: 'Learning UI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
          fontFamily: 'Poppins',
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
