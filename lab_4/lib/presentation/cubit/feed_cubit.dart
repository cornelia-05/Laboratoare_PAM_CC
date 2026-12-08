import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_feed.dart';
import 'feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  final GetFeed getFeed;

  FeedCubit(this.getFeed) : super(FeedInitial());

  Future<void> loadFeed() async {
    emit(FeedLoading());

    try {
      final feed = await getFeed();
      emit(FeedLoaded(feed));
    } catch (e) {
      emit(FeedError('Nu s-au putut încărca datele: $e'));
    }
  }
}
