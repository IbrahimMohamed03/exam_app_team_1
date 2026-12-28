import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_cubit.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_events.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_state.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/exam_answer_tile.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/exam_bottom_bar.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/exam_progress_bar.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/exam_timer_widget.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/exit_exam_dialog.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/widgets/time_out_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExamScreen extends StatelessWidget {
  final String examId;
  final int durationMinutes;
  final String examTitle;

  const ExamScreen({
    super.key,
    required this.examId,
    required this.durationMinutes,
    required this.examTitle,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (_) => const ExitExamDialog(),
        );
        if (shouldPop == true && context.mounted) {
          context.pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary),
            onPressed: () async {
              final shouldPop = await showDialog<bool>(
                context: context,
                builder: (_) => const ExitExamDialog(),
              );
              if (shouldPop == true && context.mounted) {
                context.go(Routes.homeScreen);
              }
            },
          ),
          title: Text(
            examTitle,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            BlocBuilder<ExamCubit, ExamState>(
              builder: (context, state) {
                final questionsState = state.questionsState;
                if (questionsState.isLoading ||
                    questionsState.errMsg != null ||
                    state.questions.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: ExamTimerWidget(
                    remainingSeconds: state.remainingSeconds,
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocConsumer<ExamCubit, ExamState>(
          listenWhen: (previous, current) =>
              (!previous.isTimeOut && current.isTimeOut) ||
              (previous.result == null && current.result != null),
          listener: (context, state) {
            final cubit = context.read<ExamCubit>();
            if (state.isTimeOut) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (dialogContext) => TimeOutDialog(
                  onViewScore: () {
                    Navigator.of(dialogContext).pop();
                    context.go(Routes.score, extra: cubit);
                  },
                ),
              );
            } else if (state.result != null) {
              context.go(Routes.score, extra: cubit);
            }
          },
          builder: (context, state) {
            final questionsState = state.questionsState;

            if (questionsState.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (questionsState.errMsg != null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        questionsState.errMsg!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.error, fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          final cubit = context.read<ExamCubit>();
                          cubit.onEvent(
                                LoadQuestionsEvent(
                                  examId: examId,
                                  durationMinutes: durationMinutes,
                                  examTitle: examTitle,
                                  subjectName: cubit.subjectName,
                                  subjectIcon: cubit.subjectIcon,
                                ),
                              );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        child: const Text(
                          UiStrings.Retry,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state.questions.isEmpty) {
              return const Center(
                child: Text(
                  UiStrings.NoQuestionsFound,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                ),
              );
            }

            final currentQuestion = state.questions[state.currentIndex];
            final selectedKeys = state.selectedAnswers[currentQuestion.id] ?? [];

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExamProgressBar(
                          currentIndex: state.currentIndex,
                          totalQuestions: state.questions.length,
                        ),
                        SizedBox(height: context.screenHeight * 0.03),
                        Text(
                          currentQuestion.question,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: context.screenHeight * 0.03),
                        ...currentQuestion.answers.map((answer) {
                          final isSelected = selectedKeys.contains(answer.key);
                          return ExamAnswerTile(
                            answer: answer,
                            isSelected: isSelected,
                            questionType: currentQuestion.questionType,
                            onTap: () {
                              context.read<ExamCubit>().onEvent(
                                    SelectAnswerEvent(
                                      questionId: currentQuestion.id,
                                      answerKey: answer.key,
                                      questionType: currentQuestion.questionType,
                                    ),
                                  );
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                ExamBottomBar(
                  currentIndex: state.currentIndex,
                  totalQuestions: state.questions.length,
                  isLoadingSubmit: state.submitState.isLoading,
                  onBack: () {
                    context.read<ExamCubit>().onEvent(BackQuestionEvent());
                  },
                  onNext: () {
                    context.read<ExamCubit>().onEvent(NextQuestionEvent());
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
