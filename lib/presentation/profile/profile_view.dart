import 'package:booktable/presentation/main/main_view_model.dart';
import 'package:booktable/presentation/profile/profile_view_model.dart';
import 'package:booktable/presentation/profile/widgets/editable_info_row.dart';
import 'package:booktable/presentation/profile/widgets/profile_avatar.dart';
import 'package:booktable/presentation/profile/widgets/profile_dialogs.dart';
import 'package:booktable/presentation/profile/widgets/profile_header.dart';
import 'package:booktable/presentation/profile/widgets/profile_logout_button.dart';
import 'package:booktable/presentation/profile/widgets/profile_savings_section.dart';
import 'package:booktable/presentation/resources/color_manager.dart';
import 'package:booktable/presentation/resources/strings_manager.dart';
import 'package:booktable/presentation/resources/style_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  @override
  void initState() {
    Future.microtask(
      () => ref.read(profileViewProvider.notifier).getProfileData(),
    );
    super.initState();
  }

  void _handleBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      ref.read(mainProvider.notifier).selectBottomNavigationBarIcon(0);
    }
  }

  Future<void> _onEditPhone(String currentPhone) async {
    final viewModel = ref.read(profileViewProvider.notifier);
    final updatedPhone = await showEditProfileFieldDialog(
      context: context,
      title: AppStrings.editPhoneTitle,
      initialValue: currentPhone,
      keyboardType: TextInputType.phone,
      validator: viewModel.validatePhone,
    );
    if (updatedPhone != null && mounted) {
      viewModel.updatePhone(updatedPhone);
    }
  }

  Future<void> _onEditEmail(String currentEmail) async {
    final viewModel = ref.read(profileViewProvider.notifier);
    final updatedEmail = await showEditProfileFieldDialog(
      context: context,
      title: AppStrings.editEmailTitle,
      initialValue: currentEmail,
      keyboardType: TextInputType.emailAddress,
      validator: viewModel.validateEmail,
    );
    if (updatedEmail != null && mounted) {
      viewModel.updateEmail(updatedEmail);
    }
  }

  Future<void> _onEditAvatar(String currentAvatarUrl) async {
    final viewModel = ref.read(profileViewProvider.notifier);
    final updatedUrl = await showEditProfileFieldDialog(
      context: context,
      title: AppStrings.updateAvatarTitle,
      initialValue: currentAvatarUrl,
      keyboardType: TextInputType.url,
      hintText: AppStrings.avatarUrlHint,
      validator: viewModel.validateNotEmpty,
    );
    if (updatedUrl != null && mounted) {
      viewModel.updateAvatar(updatedUrl);
    }
  }

  Future<void> _onLogoutTap() async {
    final confirmed = await showLogoutConfirmationDialog(context);
    if (confirmed && mounted) {
      ref.read(profileViewProvider.notifier).logout();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ColorManager.tertiary,
          content: Text(
            AppStrings.loggedOutMessage,
            style: StyleManager.getRegularStyle(
              color: ColorManager.white,
              fontSize: 13,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileViewProvider);

    return ColoredBox(
      color: ColorManager.secondary,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            children: [
              const SizedBox(height: 16),
              ProfileHeader(onBack: _handleBack),
              const SizedBox(height: 36),
              ProfileAvatar(
                imageUrl: profileState.avatarUrl,
                onCameraTap: () => _onEditAvatar(profileState.avatarUrl),
              ),
              const SizedBox(height: 24),
              Text(
                profileState.name,
                style: StyleManager.getBoldStyle(
                  color: ColorManager.primary,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 22),
              EditableInfoRow(
                text: profileState.phone,
                onEditTap: () => _onEditPhone(profileState.phone),
              ),
              const SizedBox(height: 16),
              EditableInfoRow(
                text: profileState.email,
                onEditTap: () => _onEditEmail(profileState.email),
              ),
              const SizedBox(height: 26),
              ProfileSavingsSection(
                savingsAmount: profileState.savingsAmount,
                onInfoTap: () => showProfileSavingsInfoDialog(context),
              ),
              const SizedBox(height: 32),
              ProfileLogoutButton(onTap: _onLogoutTap),
            ],
          ),
        ),
      ),
    );
  }
}
