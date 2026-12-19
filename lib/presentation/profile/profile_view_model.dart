import 'package:booktable/domain/models.dart';
import 'package:booktable/presentation/main/main_view_model.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileViewModel extends StateNotifier<ProfileViewModelState>
    implements ProfileViewModelInputs {
  static const String _defaultAvatarUrl =
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&auto=format&fit=crop&q=80';

  final Ref ref;

  ProfileViewModel(this.ref)
      : super(
          const ProfileViewModelState(
            name: AppStrings.defaultUserName,
            phone: AppStrings.defaultUserPhone,
            email: AppStrings.defaultUserEmail,
            avatarUrl: _defaultAvatarUrl,
            savingsAmount: 20,
          ),
        );

  @override
  void getProfileData() {
    if (state.name.isEmpty) {
      state = state.copyWith(
        name: AppStrings.defaultUserName,
        phone: AppStrings.defaultUserPhone,
        email: AppStrings.defaultUserEmail,
        avatarUrl: _defaultAvatarUrl,
        savingsAmount: 20,
      );
    }
  }

  @override
  void updatePhone(String phone) {
    final trimmed = phone.trim();
    if (trimmed.isEmpty) return;
    state = state.copyWith(phone: trimmed);
  }

  @override
  void updateEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return;
    state = state.copyWith(email: trimmed);
  }

  @override
  void updateAvatar(String avatarUrl) {
    final trimmed = avatarUrl.trim();
    if (trimmed.isEmpty) return;
    state = state.copyWith(avatarUrl: trimmed);
  }

  @override
  void logout() {
    ref.read(mainProvider.notifier).selectBottomNavigationBarIcon(0);
  }

  String? validatePhone(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AppStrings.emptyFieldError;
    }
    final digitsOnly = trimmed.replaceAll(RegExp(r'[\s\-()+]'), '');
    if (digitsOnly.length < 7 || !RegExp(r'^\d+$').hasMatch(digitsOnly)) {
      return AppStrings.invalidPhoneError;
    }
    return null;
  }

  String? validateEmail(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return AppStrings.emptyFieldError;
    }
    final emailRegex = RegExp(r'^[\w.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!emailRegex.hasMatch(trimmed)) {
      return AppStrings.invalidEmailError;
    }
    return null;
  }

  String? validateNotEmpty(String value) {
    if (value.trim().isEmpty) {
      return AppStrings.emptyFieldError;
    }
    return null;
  }
}

abstract class ProfileViewModelInputs {
  void getProfileData();
  void updatePhone(String phone);
  void updateEmail(String email);
  void updateAvatar(String avatarUrl);
  void logout();
}

final profileViewProvider =
    StateNotifierProvider<ProfileViewModel, ProfileViewModelState>(
  (ref) => ProfileViewModel(ref),
);
