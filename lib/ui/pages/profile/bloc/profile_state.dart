import 'package:equatable/equatable.dart';
import '../../../../models/entities/user.dart';

class ProfileState extends Equatable {
  final bool isLoading;
  final User? user;
  final String? errorMessage;

  const ProfileState({
    this.isLoading = false,
    this.user,
    this.errorMessage,
  });

  ProfileState copyWith({
    bool? isLoading,
    User? user,
    String? errorMessage,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, user, errorMessage];
}
