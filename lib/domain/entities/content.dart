import 'package:equatable/equatable.dart';
import 'mean.dart';

class Content extends Equatable {
  final String kind;
  final List<Mean> means;

  const Content({required this.kind, required this.means});

  @override
  List<Object?> get props => [kind, means];
}
