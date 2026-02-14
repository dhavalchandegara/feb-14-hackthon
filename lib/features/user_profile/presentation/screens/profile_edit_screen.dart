import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/user_entity.dart';
import '../riverpod/profile_notifier.dart';
import '../widgets/gender_radio_group.dart';
import '../widgets/gen_primary_button.dart';
import '../widgets/gen_text_field.dart';
import '../widgets/profile_avatar_widget.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late String _gender;
  late String _avatarUrl;

  @override
  void initState() {
    super.initState();
    final user = ref.read(profileProvider).user!;
    _nameController = TextEditingController(text: user.name);
    _emailController = TextEditingController(text: user.email);
    _phoneController = TextEditingController(text: user.phone);
    _bioController = TextEditingController(text: user.bio);
    _gender = user.gender;
    _avatarUrl = user.avatarUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    if (value.length != 10) {
      return 'Phone number must be 10 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Phone number must contain only digits';
    }
    return null;
  }

  void _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      final updatedUser = ref.read(profileProvider).user!.copyWith(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            bio: _bioController.text.trim(),
            gender: _gender,
            avatarUrl: _avatarUrl,
          );

      final success = await ref.read(profileProvider.notifier).updateProfile(updatedUser);

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully!')),
          );
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to update profile')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              ProfileAvatarWidget(
                imageUrl: _avatarUrl,
                radius: 50,
                onEdit: () {
                  // Simulate image picker or change
                  setState(() {
                    // Toggle execution just for demo
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Image picker would open here')),
                  );
                },
              ),
              const SizedBox(height: 32),
              GenTextField(
                label: 'Full Name',
                controller: _nameController,
                validator: _validateName,
                prefixIcon: const Icon(Icons.person_outline),
              ),
              const SizedBox(height: AppConstants.fieldSpacing),
              GenTextField(
                label: 'Email',
                controller: _emailController,
                validator: _validateEmail,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
              ),
              const SizedBox(height: AppConstants.fieldSpacing),
              GenTextField(
                label: 'Phone Number',
                controller: _phoneController,
                validator: _validatePhone,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_android),
                inputFormatters: [], // Add formatters if needed
              ),
              const SizedBox(height: AppConstants.fieldSpacing),
              GenderRadioGroup(
                selectedvalue: _gender,
                onChanged: (val) {
                  setState(() {
                    _gender = val;
                  });
                },
              ),
              const SizedBox(height: AppConstants.fieldSpacing),
              GenTextField(
                label: 'Bio',
                controller: _bioController,
                maxLines: 3,
                prefixIcon: const Icon(Icons.info_outline),
              ),
              const SizedBox(height: 40),
              GenPrimaryButton(
                text: 'Save Changes',
                isLoading: profileState.isSaving,
                onPressed: _saveProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
