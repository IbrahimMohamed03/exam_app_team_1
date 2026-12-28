
import 'package:bloc/bloc.dart';
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/entities/subject_entity.dart';
import 'package:exam_app_team_1/features/home/subject/data/models/paginated_subjects.dart';
import 'package:exam_app_team_1/features/home/subject/domain/usecases/get_subjects_usecase.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_events.dart';
import 'package:exam_app_team_1/features/home/subject/presentation/cubit/home_state.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class HomeCubit extends Cubit<HomeState>{
GetSubjectsUsecase _getSubjectsUsecase;
HomeCubit(this._getSubjectsUsecase):super(HomeState());

onEvent(HomeEvents event){
switch(event){

  case SubjectsEvent():
    _getSubjects();
    return;
}
}
int currentPage=1;
int totalPages=1;
final int limit =10;


Future<void> _getSubjects()async{
  currentPage=1;
  totalPages=1;
  emit(state.copyWith(subjectsState: state.subjectsState.copyWith(isLoading: true,errMsg: null)));
  BaseResponse<PaginatedSubjects> response = await _getSubjectsUsecase(page:currentPage,limit:limit);

  switch(response){
    case SuccessBaseResponse<PaginatedSubjects>():
    currentPage=response.data.currentPage;
    totalPages = response.data.numberOfPages;
      emit(state.copyWith(subjectsState: state.subjectsState.copyWith(data: response.data.subjects,errMsg: null,isLoading: false)));
    case ErrorBaseResponse<PaginatedSubjects>():
      emit(state.copyWith(subjectsState: state.subjectsState.copyWith(errMsg: response.errorMsg,isLoading: false)));

  }

}
Future<void> LoadMoreSubjects()async{
  
  if(state.isLoadingMore || currentPage>=totalPages){
    return;
  }
  emit(state.copyWith(isLoadingMore: true));
  try{
    final nextPage=currentPage+1;
  final response=await _getSubjectsUsecase(page:nextPage,limit:limit);
  switch(response){
    case SuccessBaseResponse<PaginatedSubjects>():
    currentPage=response.data.currentPage;
    totalPages = response.data.numberOfPages;
    final oldSubjects = state.subjectsState.data??[];
    emit(state.copyWith(
     
      subjectsState: state.subjectsState.copyWith(data: [...oldSubjects,...response.data.subjects])));

    case ErrorBaseResponse<PaginatedSubjects>():
    break;
    }
  }
    finally {
    emit(state.copyWith(isLoadingMore: false));
  }
  }
  
}
