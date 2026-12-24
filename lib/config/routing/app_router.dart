import 'package:exam_app_team_1/config/di/di.dart';
import 'package:exam_app_team_1/config/routing/args/answers_screen_arguments.dart';
import 'package:exam_app_team_1/config/routing/args/exam_screen_arguments.dart';
import 'package:exam_app_team_1/config/routing/args/start_exam_arguments.dart';
import 'package:exam_app_team_1/config/routing/args/subject_exams_arguments.dart'
    show SubjectExamsArgs;
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/nav_bar/main_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/auth/auth_cubit.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/forgot_password/forgot_password_cubit.dart';
import 'package:exam_app_team_1/features/auth/presentation/cubit/splash/splash_cubit.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/login_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/register_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/splash_screen.dart';
import 'package:exam_app_team_1/features/auth/presentation/screens/verification_code_screen.dart';
import 'package:exam_app_team_1/features/fake_profile_screen.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_cubit.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_events.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/screens/answers_screen.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/screens/results_screen.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_cubit.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_events.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/screens/exam_screen.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/screens/score_screen.dart';
import 'package:exam_app_team_1/features/home/start_exam/screens/start_exam_screen.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_events.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_view_model.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/screens/home_view.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_event.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_view_model.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/screens/subject_exams_screen.dart';
import 'package:exam_app_team_1/features/profile/change_password/domain/entities/change_password_params.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_events.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_state.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/cubit/profile_change_password_view_model.dart';
import 'package:exam_app_team_1/features/profile/change_password/presentation/screens/profile_change_password_screen.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:exam_app_team_1/features/profile/presentation/cubit/profile_events.dart';
import 'package:exam_app_team_1/features/profile/presentation/screens/profile_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<SplashCubit>(),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<AuthCubit>(),
          child: const RegisterScreen(),
        ),
      ),
      GoRoute(
        path: Routes.startExam,
        builder: (context, state) {
          final args = state.extra as StartExamArguments;
          return StartExamScreen(
            subjectName: args.subjectName,
            exam: args.exam,
            subjectIcon: args.subjectIcon,
          );
        },
      ),
      GoRoute(
        path: Routes.examScreen,
        builder: (context, state) {
          final args = state.extra as ExamScreenArgs;
          return BlocProvider(
            create: (_) => getIt<ExamCubit>()
              ..onEvent(LoadQuestionsEvent(
                examId: args.examId,
                durationMinutes: args.durationMinutes,
                examTitle: args.examTitle,
                subjectName: args.subjectName,
                subjectIcon: args.subjectIcon,
              )),
            child: ExamScreen(
              examId: args.examId,
              durationMinutes: args.durationMinutes,
              examTitle: args.examTitle,
            ),
          );
        },
      ),
      GoRoute(
        path: Routes.score,
        builder: (context, state) {
          final cubit = state.extra as ExamCubit?;
          if (cubit != null) {
            return BlocProvider.value(
              value: cubit,
              child: const ScoreScreen(),
            );
          }
          return const ScoreScreen();
        },
      ),
      GoRoute(
        path: Routes.answers,
        builder: (context, state) {
          final args = state.extra as AnswersScreenArgs;
          return AnswersScreen(result: args.result);
        },
      ),

      ShellRoute(
        builder: (context, state, child) => BlocProvider(
          create: (_) => getIt<ForgotPasswordCubit>(),
          child: child,
        ),
        routes: [
          GoRoute(
            path: Routes.forgotPassword,
            builder: (context, state) => const ForgotPasswordScreen(),
          ),
          GoRoute(
            path: Routes.verificationCode,
            builder: (context, state) => const VerificationCodeScreen(),
          ),
          GoRoute(
            path: Routes.resetPassword,
            builder: (context, state) => const ResetPasswordScreen(),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: Routes.homeScreen,
            builder: (context, state) => BlocProvider(
              create: (_) => getIt<HomeCubit>()..onEvent(SubjectsEvent()),
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: Routes.results,
            builder: (context, state) => BlocProvider(
              create: (_) => getIt<ResultsCubit>()..onEvent(LoadResultsEvent()),
              child: const ResultsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.profile,
            builder: (context, state) => ProfileScreen(),
          ),
  path: Routes.profile,
  builder: (context, state) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => getIt<ProfileCubit>()
          ..onEvent(GetProfileEvent()),
      ),
      BlocProvider(
        create: (_) => getIt<AuthCubit>(),
      ),
    ],
    child: const ProfileScreen(),
  ),
),
        ],
      ),
      GoRoute(
        path: Routes.subjectExams,
        builder: (context, state) {
          final args = state.extra as SubjectExamsArgs;
          return BlocProvider(
            create: (_) => getIt<SubjectExamsCubit>()
              ..onEvent(GetSubjectExamsEvent(
                subjectId: args.subjectId,
              )),
            child: SubjectExamsScreen(
              subjectName: args.subjectName,
              subjectIcon: args.subjectIcon,
            ),
          );
        },
      ),
      builder: (context,state){
 final args = state.extra as SubjectExamsArgs;
       return BlocProvider( 
     create: (_)=>getIt<SubjectExamsCubit>()..onEvent(GetSubjectExamsEvent(subjectId: args.subjectId,)),
        child: SubjectExamsScreen(subjectName: args.subjectName, subjectIcon: args.subjectIcon,),);
      }
        ),

        
     GoRoute(
  path: Routes.profileChangePassword,
  builder: (context, state) => BlocProvider(
    create: (_) => getIt<ProfileChangePasswordCubit>(),
    child: const ProfileChangePasswordScreen(),
  ),
),
    ],
  );
}
