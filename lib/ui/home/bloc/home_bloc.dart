import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<HomeInitiate>(_onAppInitiate);
  }

  /// 앱의 Initiate 시점 결과 반환
  void _onAppInitiate(
      HomeInitiate event,
      Emitter<HomeState> emit
      ){
    print('앱 시작');
  }
}