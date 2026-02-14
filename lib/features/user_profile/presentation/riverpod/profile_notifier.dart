import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/update_user_profile.dart';
import 'profile_providers.dart';

class ProfileState {
  final bool isLoading;
  final UserEntity? user;
  final String? error;
  final bool isSaving; // For edit screen saving state

  const ProfileState({
    this.isLoading = false,
    this.user,
    this.error,
    this.isSaving = false,
  });

  ProfileState copyWith({
    bool? isLoading,
    UserEntity? user,
    String? error,
    bool? isSaving,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error, // Clear error if not provided (or handle differently)
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final Ref ref;

  ProfileNotifier(this.ref) : super(const ProfileState()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, error: null);
    final getUserProfile = ref.read(getUserProfileProvider);
    final result = await getUserProfile(NoParams());

    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: 'Failed to load profile',
      ),
      (user) => state = state.copyWith(isLoading: false, user: user),
    );
  }

  Future<bool> updateProfile(UserEntity updatedUser) async {
    state = state.copyWith(isSaving: true, error: null);
    final updateUserProfile = ref.read(updateUserProfileProvider);
    final result = await updateUserProfile(UpdateProfileParams(updatedUser));

    bool success = false;
    result.fold(
      (failure) {
        state = state.copyWith(
          isSaving: false,
          error: 'Failed to update profile',
        );
        success = false;
      },
      (user) {
        state = state.copyWith(isSaving: false, user: user);
        success = true;
      },
    );
    return success;
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((
  ref,
) {
  return ProfileNotifier(ref);
});
