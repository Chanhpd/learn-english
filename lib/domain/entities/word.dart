import 'package:equatable/equatable.dart';

import 'content.dart';
import 'measure.dart';
import 'popularity.dart';
import 'snym.dart';

class WordEntity extends Equatable {
  final String id;
  final int wordId;
  final String cnVi;
  final String? kind;
  final String type;
  final Popularity popularity;
  final String? zhuyin;
  final Measure? measure;
  final String word;
  final List<Content> content;
  final String phonetic;
  final Snym? snym;
  final String pinyin;
  final int rank;
  final String? compound;

  const WordEntity({
    required this.id,
    required this.wordId,
    required this.cnVi,
    this.kind,
    required this.type,
    required this.popularity,
    this.zhuyin,
    this.measure,
    required this.word,
    required this.content,
    required this.phonetic,
    this.snym,
    required this.pinyin,
    required this.rank,
    this.compound,
  });

  @override
  List<Object?> get props => [
    id,
    wordId,
    cnVi,
    kind,
    type,
    popularity,
    zhuyin,
    measure,
    word,
    content,
    phonetic,
    snym,
    pinyin,
    rank,
    compound,
  ];
}
