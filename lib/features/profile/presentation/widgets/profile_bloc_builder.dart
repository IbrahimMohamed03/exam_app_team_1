
import 'package:exam_app_team_1/core/constants/image_paths.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_state.dart';
import 'package:exam_app_team_1/features/profile/presentation/widgets/profile_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBlocBuilder extends StatelessWidget {
  const ProfileBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.screenWidth;
    final height = context.screenHeight;

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final userState = state.userState;

        if (userState.isLoading == true) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (userState.data == null) {
          return const Center(
            child: Text('Failed to load profile'),
          );
        }

        final user = userState.data!;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.015,
          ),
          child: Column(
            children: [
              SizedBox(height: height * 0.01),

              // Profile picture
              CircleAvatar(
                radius: width * 0.055,
                backgroundImage: const AssetImage(
                  AssetImages.profile,
                ),
              ),

              SizedBox(height: height * 0.025),

              // Username
              ProfileTextField(
                label: 'User name',
                initialValue: user.username ?? '',
              ),

              SizedBox(height: height * 0.02),

              // First name and Last name
              Row(
                children: [
                  Expanded(
                    child: ProfileTextField(
                      label: 'First name',
                      initialValue: user.firstName ?? '',
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: ProfileTextField(
                      label: 'Last name',
                      initialValue: user.lastName ?? '',
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              // Email
              ProfileTextField(
                label: 'Email',
                initialValue: user.email ?? '',
              ),

              SizedBox(height: height * 0.02),

              // Phone number
              ProfileTextField(
                label: 'Phone number',
                initialValue: user.phone ?? '',
              ),

              SizedBox(height: height * 0.04),

              // Update button
              SizedBox(
                width: double.infinity,
                height: height * 0.06,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Update profile
                  },
                  child: const Text(UiStrings.update),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
