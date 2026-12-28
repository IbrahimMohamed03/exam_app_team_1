import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/auth/auth_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/widgets/profile_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(UiStrings.Profile),
        actions: [
         IconButton(
  onPressed: () async {
    await context.read<AuthCubit>().onEvent(LogoutEvent());

    if (context.mounted) {
      context.go(Routes.login);
    }
  },
  icon: const Icon(Icons.logout),
  tooltip: 'Logout',
),
        ],
      ),
      body: const ProfileBlocBuilder(),
    );
  }
}