import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/feed_repository_impl.dart';
import '../../data/services/api_service.dart';
import '../../domain/entities/feed.dart';
import '../../domain/usecases/get_feed.dart';
import '../cubit/feed_cubit.dart';
import '../cubit/feed_state.dart';
import 'courses_screen.dart';
import '../widgets/app_loading.dart';
import '../widgets/app_error_view.dart';
import '../widgets/app_card.dart';

const _blue = Color(0xFF3D5CFF);
const _ink = Color(0xFF1F1F39);
const _muted = Color(0xFF858597);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openCourses(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const CoursesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          FeedCubit(GetFeed(FeedRepositoryImpl(ApiService())))..loadFeed(),
      child: BlocBuilder<FeedCubit, FeedState>(
        builder: (context, state) {
          if (state is FeedLoading || state is FeedInitial) {
            return const Scaffold(body: AppLoading());
          }

          if (state is FeedError) {
            return Scaffold(
              body: AppErrorView(
                message: state.message,
                onRetry: () {
                  context.read<FeedCubit>().loadFeed();
                },
              ),
            );
          }

          if (state is FeedLoaded) {
            return _buildHome(context, state.feed);
          }

          return const Scaffold(body: Center(child: Text('Nu există date.')));
        },
      ),
    );
  }

  Widget _buildHome(BuildContext context, Feed feed) {
    final learnedMinutes = feed.learnedMinutes;
    final goalMinutes = feed.goalMinutes;

    final progress = goalMinutes > 0
        ? (learnedMinutes / goalMinutes).clamp(0.0, 1.0)
        : 0.0;

    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Antetul albastru si Learned today.
                SizedBox(
                  height: 230 + topPadding,
                  child: Stack(
                    children: [
                      Container(height: 183 + topPadding, color: _blue),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            SizedBox(height: 16 + topPadding),

                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        feed.greeting,
                                        style: const TextStyle(
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        feed.subtitle,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                ClipOval(
                                  child: _art(
                                    'assets/images/avatar.png',
                                    width: 36,
                                    height: 49.98,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            AppCard(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          feed.learnedTodayTitle,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: _muted,
                                          ),
                                        ),
                                      ),

                                      GestureDetector(
                                        onTap: () => _openCourses(context),
                                        child: Text(
                                          feed.myCoursesActionLabel,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: _blue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 5),

                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '${learnedMinutes}min',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: _ink,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 4,
                                        ),
                                        child: Text(
                                          ' / ${goalMinutes}min',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: _muted,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 6),

                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: LayoutBuilder(
                                      builder: (context, constraints) => Stack(
                                        children: [
                                          Container(
                                            width: constraints.maxWidth,
                                            height: 5,
                                            color: const Color(0xFFF4F3FD),
                                          ),
                                          Container(
                                            width:
                                                constraints.maxWidth * progress,
                                            height: 5,
                                            decoration: const BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0x00FFFFFF),
                                                  Color(0xFFFF5106),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 17),

                // 2. Bannerele orizontale.
                SizedBox(
                  height: 154,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _learningBanner(context, feed),
                      const SizedBox(width: 12),
                      _nextBanner(),
                    ],
                  ),
                ),

                const SizedBox(height: 27),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 3. Learning Plan.
                      Text(
                        feed.learningPlanTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: _ink,
                        ),
                      ),

                      const SizedBox(height: 13),

                      Container(
                        constraints: const BoxConstraints(minHeight: 122),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 15,
                        ),
                        decoration: _cardDecoration(),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: feed.learningPlanItems.map((item) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: _PlanRow(
                                item.title,
                                item.completed,
                                item.total,
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // 4. Cardul Meetup.
                      AppCard(
                        height: 120,
                        color: const Color(0xFFEFE0FF),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 22,
                              top: 32,
                              right: 120,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    feed.meetupTitle,
                                    style: const TextStyle(
                                      fontSize: 24.36,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF440687),
                                    ),
                                  ),
                                  Text(
                                    feed.meetupSubtitle,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF440687),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Positioned(
                              right: 12,
                              top: 10,
                              child: _art(
                                'assets/images/meetup.png',
                                width: 100,
                                height: 100,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Primul banner.
  Widget _learningBanner(BuildContext context, Feed feed) => Container(
    width: 250,
    decoration: BoxDecoration(
      color: const Color(0xFFCEECFE),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          right: 0,
          bottom: 0,
          child: _art(
            'assets/images/home_learning.png',
            width: 128,
            height: 150,
          ),
        ),

        Positioned(
          left: 18,
          top: 25,
          child: SizedBox(
            width: 277,
            child: Text(
              feed.learningPromptTitle,
              maxLines: 1,
              softWrap: false,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _ink,
              ),
            ),
          ),
        ),

        Positioned(
          left: 18,
          bottom: 18,
          child: GestureDetector(
            onTap: () => _openCourses(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFF6D1B),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                feed.learningPromptActionLabel,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  // Al doilea banner.
  Widget _nextBanner() => Container(
    width: 250,
    decoration: BoxDecoration(
      color: const Color(0xFFDBF2FF),
      borderRadius: BorderRadius.circular(16),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/home_learning_more.png',
              width: 250,
              height: 154,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
          ),
        ],
      ),
    ),
  );
}

// Rand reutilizabil din Learning Plan.
class _PlanRow extends StatelessWidget {
  final String name;
  final int done;
  final int total;

  const _PlanRow(this.name, this.done, this.total);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          value: total > 0 ? (done / total).clamp(0.0, 1.0) : 0.0,
          strokeWidth: 2.5,
          backgroundColor: const Color(0xFFEEF0FF),
          valueColor: const AlwaysStoppedAnimation(Color(0xFF737F81)),
        ),
      ),

      const SizedBox(width: 12),

      Expanded(
        child: Text(name, style: const TextStyle(fontSize: 14, color: _ink)),
      ),

      Text('$done', style: const TextStyle(fontSize: 14, color: _ink)),

      Text('/$total', style: const TextStyle(fontSize: 14, color: _muted)),
    ],
  );
}

// Decoratiunea comuna a cardurilor.
BoxDecoration _cardDecoration({Color color = Colors.white}) => BoxDecoration(
  color: color,
  borderRadius: BorderRadius.circular(14),
  boxShadow: const [
    BoxShadow(color: Color(0x100F2055), blurRadius: 12, offset: Offset(0, 5)),
  ],
);

Widget _art(String path, {required double width, required double height}) =>
    Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, error, stackTrace) =>
          SizedBox(width: width, height: height),
    );
