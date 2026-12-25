import 'package:exam_app_team_1/config/routing/args/answers_screen_arguments.dart';
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_cubit.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_events.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_state.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/widgets/result_card.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/widgets/subject_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ResultsCubit>().onEvent(LoadResultsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          UiStrings.Results,
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: BlocBuilder<ResultsCubit, ResultsState>(
        builder: (context, state) {
          final resultsState = state.resultsState;

          if (resultsState.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (resultsState.errMsg != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      resultsState.errMsg!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.error,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ResultsCubit>().onEvent(
                          LoadResultsEvent(),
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

          final groupedMap = resultsState.data ?? {};

          if (groupedMap.isEmpty) {
            return const Center(
              child: Text(
                'No results available yet.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
            );
          }

          final subjects = groupedMap.keys.toList();

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ResultsCubit>().onEvent(RefreshResultsEvent());
            },
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                final subjectName = subjects[index];
                final resultsList = groupedMap[subjectName] ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SubjectHeader(title: subjectName),
                    ...resultsList.map((result) {
                      return ResultCard(
                        result: result,
                        onTap: () {
                          context.push(
                            Routes.answers,
                            extra: AnswersScreenArgs(result: result),
                          );
                        },
                      );
                    }),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
