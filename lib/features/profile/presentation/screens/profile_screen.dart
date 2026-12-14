
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/profile/presentation/widgets/profile_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Column(
        children: [
          AppBar(
            title: Text(UiStrings.Profile),
          ),
         ProfileBlocBuilder()
        ],
      ),
    );
  }
}