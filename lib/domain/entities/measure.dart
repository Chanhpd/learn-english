import 'package:equatable/equatable.dart';

class Measure extends Equatable {
  final String measure;
  final String example;
  final String pinyin;

  const Measure({
    required this.measure,
    required this.example,
    required this.pinyin,
  });

  @override
  List<Object?> get props => [measure, example, pinyin];
}
