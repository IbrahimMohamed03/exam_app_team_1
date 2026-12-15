import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/forgot_password/forgot_password_cubit.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/forgot_password/forgot_password_state.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_state.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_view_model.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/widgets/profile_change_password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProfileChangePasswordScreen extends StatelessWidget {
  const ProfileChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileChangePasswordCubit, ProfileChangePasswordState>(
      listenWhen: (previous, current) =>
      previous.profileChangePasswordState != current.profileChangePasswordState,
      listener: (context, state) {
        final resetState = state.profileChangePasswordState;

        if (resetState.errMsg != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(resetState.errMsg!),
              backgroundColor: Colors.red,
            ),
          );
        } else if (resetState.data != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                UiStrings.PasswordResetSuccess,
              ),
              backgroundColor: AppColors.success,
            ),
          );

          context.go(Routes.login);
        }
      },
     child: const ProfileChangePasswordForm(),
    );
  }
}
