import 'package:alkhawaga/features/about_us/data/models/info_response.dart';
import 'package:alkhawaga/features/about_us/domain/use_cases/about_us_usecase.dart';
import 'package:alkhawaga/features/home/data/models/get_news_response.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:alkhawaga/features/home/domain/use_cases/get_news_usecase.dart';
import 'package:alkhawaga/features/home/domain/use_cases/get_prices_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../common/state_managment/bloc_state.dart';
import 'package:injectable/injectable.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetPricesUsecase getPricesUsecase;
  final GetNewsUsecase getNewsUsecase;
  final AboutUsUsecase aboutUsUsecase;

  HomeBloc({required this.getPricesUsecase, required this.getNewsUsecase, required this.aboutUsUsecase})
    : super(HomeState()) {
    on<GetPricesEvent>(_onGetPricesEvent);
    on<GetNewsEvent>(_onGetNewsEvent);
    on<GetInfoEvent>(_onGetInfoEvent);
  }

  Future<void> _onGetPricesEvent(GetPricesEvent event, Emitter<HomeState> emit) async {
    if (state.getPricesResponse != null) {
      emit(state.copyWith(isRefreshingPrices: true));
    } else {
      emit(state.copyWith(getPricesStatus: Status.loading));
    }
    final result = await getPricesUsecase();

    result.fold(
      (left) {
        emit(state.copyWith(getPricesStatus: Status.failure, errorMessage: left.message));
      },
      (right) {
        emit(state.copyWith(getPricesStatus: Status.success, getPricesResponse: right));
      },
    );
  }

  Future<void> _onGetNewsEvent(GetNewsEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(getNewsStatus: Status.loading));
    final result = await getNewsUsecase();

    result.fold(
      (left) {
        emit(state.copyWith(getNewsStatus: Status.failure, errorMessage: left.message));
      },
      (right) {
        emit(state.copyWith(getNewsStatus: Status.success, newsResponse: right));
      },
    );
  }

  Future<void> _onGetInfoEvent(GetInfoEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(getInfoStatus: Status.loading));
    final result = await aboutUsUsecase();

    result.fold(
      (left) {
        emit(state.copyWith(getInfoStatus: Status.failure, errorMessage: left.message));
      },
      (right) {
        emit(state.copyWith(getInfoStatus: Status.success, infoResponse: right));
      },
    );
  }
}
