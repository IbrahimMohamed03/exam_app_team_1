
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/usecases/get_subject_exams_usecase.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_event.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart' ;

@Injectable()
class SubjectExamsCubit extends Cubit<SubjectExamsState>{
  SubjectExamsCubit(this._subjectExamsUsecase):super(SubjectExamsState(
    examState: BaseState(
      data: [],
      isLoading: false,
      errMsg: null,
  )));

  final GetSubjectExamsUsecase _subjectExamsUsecase;

  onEvent(SubjectExamsEvent event){
    switch(event){

      case GetSubjectExamsEvent():
        _getExamsBySubject(event.subjectId);
        return;
       
    }
  }

Future<void> _getExamsBySubject(String subjectId)async{
  emit(state.copyWith(examState: state.examState?.copyWith(isLoading: true,errMsg: null)));
  BaseResponse<List<ExamEntity>?> response =await _subjectExamsUsecase(subjectId);
  switch(response){
    
    case SuccessBaseResponse<List<ExamEntity>?>():
     emit(state.copyWith(examState: state.examState?.copyWith(data: response.data,isLoading: false)));
    case ErrorBaseResponse<List<ExamEntity>?>():
     emit(state.copyWith(examState: state.examState?.copyWith(errMsg: response.errorMsg,isLoading: false)));

  }
}

}