// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/storage/token_storage.dart' as _i1001;
import '../../features/auth/api/api_clients/auth_api_client.dart' as _i775;
import '../../features/auth/api/data_sources/auth_data_source_imp.dart'
    as _i139;
import '../../features/auth/data/data_sources/auth_data_source.dart' as _i933;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/check_login_status_usecase.dart'
    as _i724;
import '../../features/auth/domain/usecases/forgot_password_usecase.dart'
    as _i560;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/logout_usecase.dart' as _i48;
import '../../features/auth/domain/usecases/register_usecase.dart' as _i941;
import '../../features/auth/domain/usecases/reset_password_usecase.dart'
    as _i474;
import '../../features/auth/domain/usecases/verify_reset_code_usecase.dart'
    as _i694;
import '../../features/auth/presentation/cubit/auth/auth_cubit.dart' as _i546;
import '../../features/auth/presentation/cubit/forgot_password/forgot_password_cubit.dart'
    as _i344;
import '../../features/auth/presentation/cubit/splash/splash_cubit.dart'
    as _i22;
import '../../features/home/questions/api/api_clients/questions_api_client.dart'
    as _i720;
import '../../features/home/questions/api/data_sources/questions_data_source_impl.dart'
    as _i105;
import '../../features/home/questions/data/datasources/questions_data_source.dart'
    as _i692;
import '../../features/home/questions/data/repositories/questions_repository_impl.dart'
    as _i160;
import '../../features/home/questions/domain/repositories/questions_repository.dart'
    as _i357;
import '../../features/home/questions/domain/usecases/get_exam_questions_usecase.dart'
    as _i189;
import '../../features/home/questions/domain/usecases/submit_exam_answers_usecase.dart'
    as _i751;
import '../../features/home/questions/presentation/cubit/exam_cubit.dart'
    as _i117;
import '../../features/home/Results/api/api_clients/results_api_client.dart'
    as _i878;
import '../../features/home/Results/api/data_sources/results_data_source_impl.dart'
    as _i507;
import '../../features/home/Results/data/datasources/results_data_source.dart'
    as _i1006;
import '../../features/home/Results/data/repositories/results_repository_impl.dart'
    as _i259;
import '../../features/home/Results/domain/repositories/results_repository.dart'
    as _i823;
import '../../features/home/Results/domain/usecases/clear_local_results_usecase.dart'
    as _i963;
import '../../features/home/Results/domain/usecases/get_local_results_usecase.dart'
    as _i750;
import '../../features/home/Results/domain/usecases/get_results_usecase.dart'
    as _i763;
import '../../features/home/Results/domain/usecases/save_local_result_usecase.dart'
    as _i524;
import '../../features/home/Results/presentation/cubit/results_cubit.dart'
    as _i537;
import '../../features/home/subject/api/api_clients/home_api_client.dart'
    as _i943;
import '../../features/home/subject/api/data_sources/home_data_source_impl.dart'
    as _i885;
import '../../features/home/subject/data/datasources/home_data_source.dart'
    as _i729;
import '../../features/home/subject/data/repositories/home_repository_impl.dart'
    as _i429;
import '../../features/home/subject/domain/repositories/home_repository.dart'
    as _i1007;
import '../../features/home/subject/domain/usecases/get_subjects_usecase.dart'
    as _i128;
import '../../features/home/subject/presentation/cubit/home_view_model.dart'
    as _i481;
import '../../features/home/subject_exams/api/api_clients/subject_exams_api_client.dart'
    as _i884;
import '../../features/home/subject_exams/api/data_sources/subject_exam_data_source_imp.dart'
    as _i247;
import '../../features/home/subject_exams/data/data_sources/subject_exams_data_source.dart'
    as _i852;
import '../../features/home/subject_exams/data/repositories/subject_exams_repository_imp.dart'
    as _i516;
import '../../features/home/subject_exams/domain/repositories/subject_exams_repository.dart'
    as _i171;
import '../../features/home/subject_exams/domain/usecases/get_subject_exams_usecase.dart'
    as _i158;
import '../../features/home/subject_exams/presentation/cubit/subject_exams_view_model.dart'
    as _i697;
import '../../features/profile/api/api_clients/profile_client.dart' as _i945;
import '../../features/profile/api/datasources/profile_data_source_imp.dart'
    as _i481;
import '../../features/profile/change_password/api/api_clients/change_password_api_client.dart'
    as _i233;
import '../../features/profile/change_password/api/datasources/change_password_datasource_imp.dart'
    as _i882;
import '../../features/profile/change_password/data/datasources/change_password_datasource.dart'
    as _i505;
import '../../features/profile/change_password/data/repositories/change_password_repository_imp.dart'
    as _i587;
import '../../features/profile/change_password/domain/repositories/change_password_repository.dart'
    as _i586;
import '../../features/profile/change_password/domain/usecases/change_password_usecase.dart'
    as _i210;
import '../../features/profile/change_password/presentation/cubit/profile_change_password_view_model.dart'
    as _i321;
import '../../features/profile/data/datasources/profile_data_source.dart'
    as _i406;
import '../../features/profile/data/repositories/profile_repository_imp.dart'
    as _i280;
import '../../features/profile/domain/repositories/profile_repository.dart'
    as _i894;
import '../../features/profile/domain/usecases/edit_profile_usecase.dart'
    as _i993;
import '../../features/profile/domain/usecases/get_profile_usecase.dart'
    as _i965;
import '../../features/profile/presentation/cubit/profile_cubit.dart' as _i36;
import '../dio/auth_interceptor.dart' as _i839;
import '../dio/dio.dart' as _i889;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i1001.TokenStorage>(() => _i1001.TokenStorage());
    gh.lazySingleton<_i839.AuthInterceptor>(
      () => _i839.AuthInterceptor(gh<_i1001.TokenStorage>()),
    );
    gh.lazySingleton<_i1006.ResultsLocalDataSource>(
      () => _i507.ResultsLocalDataSourceImpl(),
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio(gh<_i839.AuthInterceptor>()));
    gh.lazySingleton<_i775.AuthApiClient>(
      () => _i775.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i878.ResultsApiClient>(
      () => _i878.ResultsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i720.QuestionsApiClient>(
      () => _i720.QuestionsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i943.HomeApiClient>(
      () => _i943.HomeApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i884.SubjectExamsApiClient>(
      () => _i884.SubjectExamsApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i945.ProfileApiClient>(
      () => _i945.ProfileApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i233.ChangePasswordApiClient>(
      () => _i233.ChangePasswordApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i692.QuestionsDataSource>(
      () => _i105.QuestionsDataSourceImpl(gh<_i720.QuestionsApiClient>()),
    );
    gh.lazySingleton<_i729.HomeDataSource>(
      () => _i885.HomeDataSourceImp(gh<_i943.HomeApiClient>()),
    );
    gh.lazySingleton<_i852.SubjectExamsDataSource>(
      () => _i247.SubjectExamDataSourceImp(gh<_i884.SubjectExamsApiClient>()),
    );
    gh.lazySingleton<_i357.QuestionsRepository>(
      () => _i160.QuestionsRepositoryImpl(gh<_i692.QuestionsDataSource>()),
    );
    gh.lazySingleton<_i933.AuthDataSource>(
      () => _i139.AuthDataSourceImp(gh<_i775.AuthApiClient>()),
    );
    gh.lazySingleton<_i1006.ResultsRemoteDataSource>(
      () => _i507.ResultsRemoteDataSourceImpl(gh<_i878.ResultsApiClient>()),
    gh.lazySingleton<_i406.ProfileDataSource>(
      () => _i481.ProfileDataSourceImp(gh<_i945.ProfileApiClient>()),
    );
    gh.factory<_i505.ChangePasswordDatasource>(
      () => _i882.ChangePasswordDatasourceImp(
        gh<_i233.ChangePasswordApiClient>(),
      ),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(
        gh<_i933.AuthDataSource>(),
        gh<_i1001.TokenStorage>(),
      ),
    );
    gh.lazySingleton<_i1007.HomeRepository>(
      () => _i429.HomeRepositoryImpl(gh<_i729.HomeDataSource>()),
    );
    gh.lazySingleton<_i894.ProfileRepository>(
      () => _i280.ProfileRepositoryImp(gh<_i406.ProfileDataSource>()),
    );
    gh.lazySingleton<_i189.GetExamQuestionsUseCase>(
      () => _i189.GetExamQuestionsUseCase(gh<_i357.QuestionsRepository>()),
    );
    gh.lazySingleton<_i751.SubmitExamAnswersUseCase>(
      () => _i751.SubmitExamAnswersUseCase(gh<_i357.QuestionsRepository>()),
    );
    gh.lazySingleton<_i823.ResultsRepository>(
      () => _i259.ResultsRepositoryImpl(
        gh<_i1006.ResultsRemoteDataSource>(),
        gh<_i1006.ResultsLocalDataSource>(),
      ),
    gh.factory<_i48.LogoutUsecase>(
      () => _i48.LogoutUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i724.CheckLoginStatusUsecase>(
      () => _i724.CheckLoginStatusUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i560.ForgotPasswordUsecase>(
      () => _i560.ForgotPasswordUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i188.LoginUsecase>(
      () => _i188.LoginUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i941.RegisterUsecase>(
      () => _i941.RegisterUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i474.ResetPasswordUsecase>(
      () => _i474.ResetPasswordUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i694.VerifyResetCodeUsecase>(
      () => _i694.VerifyResetCodeUsecase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i965.GetProfileUsecase>(
      () => _i965.GetProfileUsecase(gh<_i894.ProfileRepository>()),
    );
    gh.factory<_i993.EditProfileUseCase>(
      () => _i993.EditProfileUseCase(gh<_i894.ProfileRepository>()),
    );
    gh.lazySingleton<_i171.SubjectExamsRepository>(
      () => _i516.SubjectExamsRepositoryImp(gh<_i852.SubjectExamsDataSource>()),
    );
    gh.factory<_i586.ChangePasswordRepository>(
      () => _i587.ChangePasswordRepositoryImp(
        gh<_i505.ChangePasswordDatasource>(),
        gh<_i1001.TokenStorage>(),
      ),
    );
    gh.lazySingleton<_i158.GetSubjectExamsUsecase>(
      () => _i158.GetSubjectExamsUsecase(gh<_i171.SubjectExamsRepository>()),
    );
    gh.factory<_i117.ExamCubit>(
      () => _i117.ExamCubit(
        gh<_i189.GetExamQuestionsUseCase>(),
        gh<_i751.SubmitExamAnswersUseCase>(),
      ),
    );
    gh.factory<_i36.ProfileCubit>(
      () => _i36.ProfileCubit(
        gh<_i965.GetProfileUsecase>(),
        editProfileUsecase: gh<_i993.EditProfileUseCase>(),
      ),
    );
    gh.factory<_i344.ForgotPasswordCubit>(
      () => _i344.ForgotPasswordCubit(
        gh<_i560.ForgotPasswordUsecase>(),
        gh<_i694.VerifyResetCodeUsecase>(),
        gh<_i474.ResetPasswordUsecase>(),
      ),
    );
    gh.lazySingleton<_i128.GetSubjectsUsecase>(
      () => _i128.GetSubjectsUsecase(gh<_i1007.HomeRepository>()),
    );
    gh.factory<_i697.SubjectExamsCubit>(
      () => _i697.SubjectExamsCubit(gh<_i158.GetSubjectExamsUsecase>()),
    );
    gh.factory<_i963.ClearLocalResultsUseCase>(
      () => _i963.ClearLocalResultsUseCase(gh<_i823.ResultsRepository>()),
    );
    gh.factory<_i750.GetLocalResultsUseCase>(
      () => _i750.GetLocalResultsUseCase(gh<_i823.ResultsRepository>()),
    );
    gh.factory<_i763.GetResultsUseCase>(
      () => _i763.GetResultsUseCase(gh<_i823.ResultsRepository>()),
    );
    gh.factory<_i524.SaveLocalResultUseCase>(
      () => _i524.SaveLocalResultUseCase(gh<_i823.ResultsRepository>()),
    gh.factory<_i210.ChangePasswordUsecase>(
      () => _i210.ChangePasswordUsecase(gh<_i586.ChangePasswordRepository>()),
    );
    gh.factory<_i22.SplashCubit>(
      () => _i22.SplashCubit(gh<_i724.CheckLoginStatusUsecase>()),
    );
    gh.factory<_i546.AuthCubit>(
      () => _i546.AuthCubit(
        gh<_i188.LoginUsecase>(),
        gh<_i941.RegisterUsecase>(),
        gh<_i48.LogoutUsecase>(),
      ),
    );
    gh.factory<_i321.ProfileChangePasswordCubit>(
      () => _i321.ProfileChangePasswordCubit(
        changePasswordUsecase: gh<_i210.ChangePasswordUsecase>(),
      ),
    );
    gh.factory<_i481.HomeCubit>(
      () => _i481.HomeCubit(gh<_i128.GetSubjectsUsecase>()),
    );
    gh.factory<_i537.ResultsCubit>(
      () => _i537.ResultsCubit(
        gh<_i750.GetLocalResultsUseCase>(),
        gh<_i787.AuthRepository>(),
      ),
    );
    gh.factory<_i117.ExamCubit>(
      () => _i117.ExamCubit(
        gh<_i189.GetExamQuestionsUseCase>(),
        gh<_i751.SubmitExamAnswersUseCase>(),
        gh<_i524.SaveLocalResultUseCase>(),
        gh<_i787.AuthRepository>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i889.DioModule {}
