import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tinh_app/app/features/welcome/cubit/welcome_state.dart';

class WelcomeCubit extends Cubit<WelcomeState> {
  WelcomeCubit() : super(const WelcomeState());

  void setPageIndex(int index) {
    emit(state.copyWith(pageIndex: index));
  }
}
