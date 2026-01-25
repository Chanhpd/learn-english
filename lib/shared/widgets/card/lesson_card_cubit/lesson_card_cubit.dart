import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'lesson_card_state.dart';

class LessonCardCubit extends Cubit<LessonCardState> {
  LessonCardCubit() : super(const LessonCardInitial());
}
