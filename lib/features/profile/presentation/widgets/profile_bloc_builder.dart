import 'package:exam_app_team_1/config/regex/regex_handler.dart';
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/image_paths.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/profile/domain/entities/edit_profile_params.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
     addControllerListeners();
    _controllersInitialized=true;
    }


    bool hasChanges = false;
    void checkForChanges(){
      if(!_controllersInitialized){
        return;
      }
      final user = context.read<ProfileCubit>().state.userState.data!;
       final changed =
      userNameController.text != (user.username ?? '') ||
      firstNameController.text != (user.firstName ?? '') ||
      lastNameController.text != (user.lastName ?? '') ||
      phoneController.text != (user.phone ?? '')||
       emailController.text != (user.email ?? '');

  setState(() {
    hasChanges = changed;
  });

    }

    void addControllerListeners(){
      userNameController.addListener(checkForChanges);
      firstNameController.addListener(checkForChanges);
      lastNameController.addListener(checkForChanges);
      phoneController.addListener(checkForChanges);
      emailController.addListener(checkForChanges);
      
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
    final theme = Theme.of(context);
    return BlocConsumer<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final userState = state.userState;

        if (userState.isLoading == true) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

       if (userState.data == null) {
  return const Center(
    child: Text(UiStrings.FailedToLoadProfile),
  );
}

        final user = userState.data!;
        initializeControllers(user);

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.015,
          ),
          child: Form(
             key: _formKey,
            child: Column(
              children: [
              SizedBox(height: height * 0.01),
              // Profile picture
              CircleAvatar(
                radius: width * 0.075,
                backgroundImage: const AssetImage(
                  AssetImages.profile,
                ),
              ),

              SizedBox(height: height * 0.025),
// Username
              // Username
TextFormField(
  validator: (val){
         return RegexHandler.validateUsername(val);
        },
  controller: userNameController,
  decoration: const InputDecoration(
    labelText: UiStrings.UserName,
  ),
),

SizedBox(height: height * 0.02),

// First name and Last name
Row(
  children: [
    Expanded(
      child: TextFormField(
        validator: (val){
         return RegexHandler.validateName(val, firstNameController.text);
        },
        controller: firstNameController,
        decoration: const InputDecoration(
          labelText: UiStrings.FirstName,
        ),
      ),
    ),
    SizedBox(width: width * 0.03),
    Expanded(
      child: TextFormField(
        validator: (val){
         return RegexHandler.validateName(val, lastNameController.text);
        },
        controller: lastNameController,
        decoration: const InputDecoration(
          labelText: UiStrings.LastName,
        ),
      ),
    ),
  ],
),

SizedBox(height: height * 0.02),

// Email
TextFormField(
  validator: (val){
         return RegexHandler.validateEmail(val);
        },
  controller: emailController,
  decoration: const InputDecoration(
    labelText: UiStrings.Email,
  ),
),

SizedBox(height: height * 0.02),

// Phone number
TextFormField(
  initialValue: UiStrings.stars,
  readOnly: true,
  obscureText: true,
  decoration: InputDecoration(
    suffix: InkWell(
      onTap: () {
        context.push(Routes.profileChangePassword);
      },
      child: Text(
        UiStrings.change,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    labelText: UiStrings.password,
  ),
),
 SizedBox(height: context.screenHeight * 0.02),
// Phone number
TextFormField(
  validator: (val){
         return RegexHandler.validatePhone(val);
        },
  controller: phoneController,
  decoration: const InputDecoration(
    labelText: UiStrings.PhoneNumber,
  ),
),

              SizedBox(height: height * 0.04),
              // Update button
              SizedBox(
                width: double.infinity,
                height: height * 0.06,
                child: ElevatedButton(
                  onPressed: hasChanges?() {
                    if(!_formKey.currentState!.validate()){
                      return;
                    }
                    context.read<ProfileCubit>()..onEvent(
                EditProfileEvent(
                 params: EditProfileParams(
                  firstName: firstNameController.text, lastName: lastNameController.text, username: userNameController.text, phone: phoneController.text, email: emailController.text)
                      ));
                  }: null,
                  child: const Text(UiStrings.update),
                ),
              ),
              
            ],
            ),
            
          ),
        );
      }, 
      listener: (BuildContext context, ProfileState state) {  
        if(state.userState.isSuccess){
          ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
           SnackBar( content: Text('Profile updated successfully!'),
            backgroundColor: Colors.green,));
        }
         if (state.userState.errMsg!=null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(state.userState.errMsg ?? 'Something went wrong!'),
            backgroundColor: Colors.red,
          ),
        );
    }
      },
    );
  }
}
