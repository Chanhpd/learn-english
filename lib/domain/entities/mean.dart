import 'package:equatable/equatable.dart';

class Mean extends Equatable {
  final String explain;
  final List<Example>? examples;
  final String mean;

  const Mean({
    required this.explain,
    required this.mean,
    required this.examples,
  });

  @override
  List<Object?> get props => [explain, mean, examples];
}

class Example {
  final String id;
  final int exampleId;
  final String mean;
  final String example;
  final String pronoun;
  final String chinesePronoun;
  final ExampleType type;
  final String vietnamesePronoun;

  Example({
    required this.id,
    required this.exampleId,
    required this.mean,
    required this.example,
    required this.pronoun,
    required this.chinesePronoun,
    required this.type,
    required this.vietnamesePronoun,
  });
}

enum ExampleType { chineseVietnamese, chineseEnglish, chineseChinese }
