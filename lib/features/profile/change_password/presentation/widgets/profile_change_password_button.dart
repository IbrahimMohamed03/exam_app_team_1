
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_state.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


class ProfileChangePasswordButton extends StatelessWidget {
  const ProfileChangePasswordButton({
    super.key,
    required this.onPressed,
    required this.isLoading,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileChangePasswordCubit,
        ProfileChangePasswordState>(
      buildWhen: (previous, current) =>
          previous.profileChangePasswordState.isLoading !=
          current.profileChangePasswordState.isLoading,

      listenWhen: (previous, current) =>
          previous.profileChangePasswordState !=
          current.profileChangePasswordState,

      listener: (context, state) {
        final passwordState = state.profileChangePasswordState;

        if (passwordState.errMsg != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(passwordState.errMsg!),
              backgroundColor: Colors.red,
            ),
          );
        } else if (passwordState.isSuccess ==true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(UiStrings.passwordChanged),
              backgroundColor: Colors.green,
            ),
          );

          context.pop();
        }
      },

      builder: (context, state) {
        final isLoading =
            state.profileChangePasswordState.isLoading;

        return SizedBox(
          height: 48,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            child: isLoading
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    UiStrings.Continue,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}