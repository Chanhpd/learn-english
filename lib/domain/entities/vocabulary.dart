import 'dart:core';

enum WordFomation { noun, verb, adjective, adverb }

class Vocabulary {
  final String word;
  final String pronunciation;
  final String definition;
  final WordFomation wordFomation;
  final List<Meaning> meanings;
  final List<Synonym>? synonyms;
  final List<Sentence>? sentences;

  Vocabulary({
    required this.word,
    required this.pronunciation,
    required this.definition,
    required this.wordFomation,
    required this.meanings,
    required this.synonyms,
    required this.sentences,
  });
}

class Synonym {
  final int id;
  final String synonym;

  Synonym({required this.id, required this.synonym});
}

class Meaning {
  final String meaning;
  final List<Sentence> example;

  Meaning({required this.meaning, required this.example});
}

class Sentence {
  final String chineseSentence;
  final String transcription;
  final String englishSentence;

  Sentence({
    required this.chineseSentence,
    this.transcription = "",
    required this.englishSentence,
  });
}

class Grammar {
  final String grammar;
  final List<Sentence> sentences;

  Grammar({required this.grammar, this.sentences = const []});
}
