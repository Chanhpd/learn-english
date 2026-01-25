import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../repositories/auth_repository.dart';
import 'profile_state.dart';

/// ProfileCubit - manages profile page state
class ProfileCubit extends Cubit<ProfileState> {
  final AuthRepository _authRepository;

  ProfileCubit(this._authRepository) : super(const ProfileState());

  /// Load user profile
  Future<void> loadProfile() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final user = await _authRepository.getCurrentUser();
      
      if (user != null) {
        emit(state.copyWith(isLoading: false, user: user));
      } else {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'User not found',
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  /// Refresh profile data
  Future<void> refreshProfile() async {
    await loadProfile();
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _authRepository.logout();
      emit(const ProfileState());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
