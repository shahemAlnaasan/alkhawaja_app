part of 'home_bloc.dart';

class HomeState extends Equatable {
  final Status? getPricesStatus;
  final Status? getNewsStatus;
  final Status? getInfoStatus;
  final String? errorMessage;
  final GetPricesResponse? getPricesResponse;
  final NewsResponse? newsResponse;
  final InfoResponse? infoResponse;
  final bool? isRefreshingPrices;

  const HomeState({
    this.getPricesStatus,
    this.getInfoStatus,
    this.errorMessage,
    this.getPricesResponse,
    this.getNewsStatus,
    this.newsResponse,
    this.infoResponse,
    this.isRefreshingPrices,
  });

  HomeState copyWith({
    Status? getPricesStatus,
    Status? getNewsStatus,
    Status? getInfoStatus,
    String? errorMessage,
    GetPricesResponse? getPricesResponse,
    NewsResponse? newsResponse,
    InfoResponse? infoResponse,
    bool? isRefreshingPrices,
  }) {
    return HomeState(
      getPricesStatus: getPricesStatus ?? this.getPricesStatus,
      getInfoStatus: getInfoStatus ?? this.getInfoStatus,
      getNewsStatus: getNewsStatus ?? this.getNewsStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      getPricesResponse: getPricesResponse ?? this.getPricesResponse,
      newsResponse: newsResponse ?? this.newsResponse,
      infoResponse: infoResponse ?? this.infoResponse,
      isRefreshingPrices: isRefreshingPrices ?? this.isRefreshingPrices,
    );
  }

  @override
  List<Object?> get props => [
    getPricesStatus,
    getInfoStatus,
    getNewsStatus,
    errorMessage,
    getPricesResponse,
    newsResponse,
    infoResponse,
    isRefreshingPrices,
  ];
}
