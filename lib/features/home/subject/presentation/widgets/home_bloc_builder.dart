


import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_state.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_view_model.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBlocBuilder extends StatefulWidget {
   const HomeBlocBuilder({super.key, required this.searchQuery});

  final String searchQuery;

  @override
  State<HomeBlocBuilder> createState() => _HomeBlocBuilderState();
}

class _HomeBlocBuilderState extends State<HomeBlocBuilder> {
  late final ScrollController _scrollController;
  @override
 void initState(){
  super.initState();
  _scrollController = ScrollController();
  _scrollController.addListener((){
    if(_scrollController.position.pixels>= (_scrollController.position.maxScrollExtent-200)){
      context.read<HomeCubit>().LoadMoreSubjects();
    }
  });

 }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    AppBarTheme theme;
    return  Scaffold(
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final subjectState = state.subjectsState;
            final subjects = subjectState.data ?? [];

            if (subjectState.isLoading == true) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (subjectState.errMsg != null && subjects.isEmpty) {
              return Center(
                child: Text(subjectState.errMsg!),
              );
            }

            final filteredSubjects = subjects.where((subject) {
              return subject.name
                  .toLowerCase()
                  .contains(widget.searchQuery);
            }).toList();

            if (filteredSubjects.isEmpty) {
              return const Center(
                child: Text(UiStrings.NoSubjectsAvailable),
              );
            }

            return ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(top: 4),
              itemCount: filteredSubjects.length+1,
              itemBuilder: (context, idx) {
                if(idx==filteredSubjects.length){
                  return context.read<HomeCubit>().state.isLoadingMore?
                   const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator(),),
                   ):  SizedBox.shrink();
                }
                return SubjectCard(
                  subject: filteredSubjects[idx],
                );
              },
            );
          },
        ),
    );
  }
}