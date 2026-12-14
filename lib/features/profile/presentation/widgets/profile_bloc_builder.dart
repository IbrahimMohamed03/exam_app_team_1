import 'package:exam_app_team_1/core/constants/image_paths.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_state.dart';
import 'package:exam_app_team_1/features/profile/presentation/widgets/profile_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBlocBuilder extends StatefulWidget {
  const ProfileBlocBuilder({super.key});

  @override
  State<ProfileBlocBuilder> createState() => _ProfileBlocBuilderState();
}

class _ProfileBlocBuilderState extends State<ProfileBlocBuilder> {

    final _formKey = GlobalKey<FormState>();
     bool _controllersInitialized = false;

    TextEditingController userNameController = TextEditingController();
    TextEditingController firstNameController = TextEditingController();
    TextEditingController lastNameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController phoneController = TextEditingController();

    void initializeControllers(user){
      if(_controllersInitialized){
        return;
      }

    userNameController.text = user.username ?? '';
    firstNameController.text = user.firstName ?? '';
    lastNameController.text = user.lastName ?? '';
    emailController.text = user.email ?? '';
    phoneController.text = user.phone ?? '';
    _controllersInitialized=true;
    }

    void updateProfile(){
      if(!_formKey.currentState!.validate()){
        return;
      }
    }

      @override
  void dispose() {
    userNameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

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
          child: Form(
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
               
                controller: userNameController,
              ),

              SizedBox(height: height * 0.02),

              // First name and Last name
              Row(
                children: [
                  Expanded(
                    child: ProfileTextField(
                      label: 'First name',
                      
                      controller: firstNameController,
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: ProfileTextField(
                      label: 'Last name',
                     
                      controller: lastNameController,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              // Email
              ProfileTextField(
                label: 'Email',
              
                controller: emailController,
              ),

              SizedBox(height: height * 0.02),

              // Phone number
              ProfileTextField(
                label: 'Phone number',
                
                controller: phoneController,
              ),

              SizedBox(height: height * 0.04),

              // Update button
              SizedBox(
                width: double.infinity,
                height: height * 0.06,
                child: ElevatedButton(
                  onPressed: () {
                    if(!_formKey.currentState!.validate()){
                      return;
                    }
                    context.read<ProfileCubit>()..onEvent(
                      EditProfileEvent(
                        params: EditProfileParams(firstName: firstNameController.text, lastName: lastNameController.text, username: userNameController.text, phone: phoneController.text)
                      ));
                  },
                  child: const Text(UiStrings.update),
                ),
              ),
              
            ],
            ),
            
          ),
        );
      },
    );
  }
}
