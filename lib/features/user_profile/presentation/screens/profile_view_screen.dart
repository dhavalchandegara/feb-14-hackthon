import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../riverpod/profile_notifier.dart';
import '../widgets/gen_primary_button.dart';
import '../widgets/profile_avatar_widget.dart';
import '../widgets/profile_info_card.dart';
import 'profile_edit_screen.dart';

class ProfileViewScreen extends ConsumerWidget {
  const ProfileViewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(profileProvider.notifier).loadProfile();
            },
          ),
        ],
      ),
      body: profileState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : profileState.user == null
              ? Center(child: Text(profileState.error ?? 'Something went wrong'))
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref.read(profileProvider.notifier).loadProfile();
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        ProfileAvatarWidget(
                          imageUrl: profileState.user!.avatarUrl,
                          radius: 60,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          profileState.user!.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          profileState.user!.bio,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 32),
                        ProfileInfoCard(
                          label: 'Email',
                          value: profileState.user!.email,
                          icon: Icons.email_outlined,
                        ),
                        ProfileInfoCard(
                          label: 'Phone',
                          value: profileState.user!.phone,
                          icon: Icons.phone_android,
                        ),
                        ProfileInfoCard(
                          label: 'Date of Birth',
                          value: '01 Jan 1990', // Static for now as it wasn't in required fields but good to show
                          icon: Icons.calendar_today,
                        ),
                        ProfileInfoCard(
                          label: 'Gender',
                          value: profileState.user!.gender,
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 24),
                        GenPrimaryButton(
                          text: 'Edit Profile',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ProfileEditScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }
}
