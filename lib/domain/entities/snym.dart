import 'package:equatable/equatable.dart';

class Snym extends Equatable {
  final List<String> synonyms;
  final List<String> antonyms;

  const Snym({required this.synonyms, required this.antonyms});

  @override
  List<Object?> get props => [synonyms, antonyms];
}
