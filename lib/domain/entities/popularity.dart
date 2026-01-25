import 'package:equatable/equatable.dart';

class Popularity extends Equatable {
  final int search;
  final int notebook;

  const Popularity({required this.search, required this.notebook});

  @override
  List<Object?> get props => [search, notebook];
}
