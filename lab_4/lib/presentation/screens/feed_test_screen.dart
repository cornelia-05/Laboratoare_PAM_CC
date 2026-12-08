import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/feed_repository_impl.dart';
import '../../data/services/api_service.dart';
import '../../domain/usecases/get_feed.dart';
import '../cubit/feed_cubit.dart';
import '../cubit/feed_state.dart';

class FeedTestScreen extends StatelessWidget {
  const FeedTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          FeedCubit(GetFeed(FeedRepositoryImpl(ApiService())))..loadFeed(),
      child: Scaffold(
        appBar: AppBar(title: const Text('REST API Test')),
        body: BlocBuilder<FeedCubit, FeedState>(
          builder: (context, state) {
            if (state is FeedLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is FeedLoaded) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.feed.greeting,
                      style: const TextStyle(fontSize: 24),
                    ),
                    Text(state.feed.subtitle),
                    const SizedBox(height: 16),
                    Text(
                      'Progres: ${state.feed.learnedMinutes}'
                      '/${state.feed.goalMinutes} minute',
                    ),
                  ],
                ),
              );
            }

            if (state is FeedError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<FeedCubit>().loadFeed(),
                      child: const Text('Reîncearcă'),
                    ),
                  ],
                ),
              );
            }

            return const Center(child: Text('Pregătire date...'));
          },
        ),
      ),
    );
  }
}
