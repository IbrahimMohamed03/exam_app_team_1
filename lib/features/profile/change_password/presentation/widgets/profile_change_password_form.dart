import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/auth/presentation/widgets/reset_password/reset_password_button.dart';
import 'package:exam_app_team_1/features/auth/presentation/widgets/reset_password/reset_password_fields.dart';
import 'package:exam_app_team_1/features/auth/presentation/widgets/reset_password/reset_password_header.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_events.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_state.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_view_model.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/widgets/profile_change_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileChangePasswordForm extends StatefulWidget {
  const ProfileChangePasswordForm({super.key});

  @override
  State<ProfileChangePasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<ProfileChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _newPasswordController =TextEditingController();
  final TextEditingController _confirmPasswordController =TextEditingController();
  final TextEditingController _oldPasswordController = TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
  if (!(_formKey.currentState?.validate() ?? false)) return;

  context.read<ProfileChangePasswordCubit>().onEvent(
    ChangePasswordEvent(
      params: ChangePasswordParams(
        confirmNewPassword: _confirmPasswordController.text, 
        currentPassword: _oldPasswordController.text, 
        newPassword: _newPasswordController.text
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: context.screenHeight * 0.02),

                const ResetPasswordHeader(),

                SizedBox(height: context.screenHeight * 0.03),
                SizedBox(height: context.screenHeight * 0.04),

                TextFormField(
                  controller: _oldPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                  labelText: UiStrings.currentPassword,
                  hintText: UiStrings.EnterCurrentPassword
                  ),
                ),
                 SizedBox(height: context.screenHeight * 0.04),
                ResetPasswordFields(
                  newPasswordController: _newPasswordController,
                  confirmPasswordController: _confirmPasswordController,
                ),

                SizedBox(height: context.screenHeight * 0.075),

                BlocSelector<ProfileChangePasswordCubit,ProfileChangePasswordState, bool>(
                  selector: (state)=>state.profileChangePasswordState.isLoading, 
                  builder: (context,isLoading){
                    return ProfileChangePasswordButton(
      onPressed: _onSubmit,
      isLoading: isLoading,
    );
                  }
                  ),

                SizedBox(height: context.screenHeight * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
