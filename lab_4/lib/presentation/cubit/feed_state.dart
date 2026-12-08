import '../../domain/entities/feed.dart';

abstract class FeedState {}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {}

class FeedLoaded extends FeedState {
  final Feed feed;

  FeedLoaded(this.feed);
}

class FeedError extends FeedState {
  final String message;

  FeedError(this.message);
}
