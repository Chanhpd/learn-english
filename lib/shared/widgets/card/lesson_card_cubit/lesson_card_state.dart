part of 'lesson_card_cubit.dart';

sealed class LessonCardState extends Equatable {
  const LessonCardState();

  @override
  List<Object> get props => [];
}

final class LessonCardInitial extends LessonCardState {
  final String title;
  final String description;
  final String imageUrl;
  final int learned;
  final int total;

  const LessonCardInitial({
    this.title = 'Title',
    this.description = "Description",
    this.imageUrl = 'assets/images/home_card_1.png',
    this.learned = 0,
    this.total = 1,
  });

  @override
  List<Object> get props => [title, description, imageUrl, learned, total];
}
