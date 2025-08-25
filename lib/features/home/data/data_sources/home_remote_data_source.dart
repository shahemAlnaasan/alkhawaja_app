import 'package:alkhawaga/features/home/data/models/get_news_response.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/config/endpoints.dart';
import '../../../../core/network/api_handler.dart';
import '../../../../core/network/exceptions.dart';
import '../../../../core/network/http_client.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeRemoteDataSource with ApiHandler {
  final HTTPClient httpClient;

  HomeRemoteDataSource({required this.httpClient});

  Future<Either<Failure, GetPricesResponse>> currencies() async {
    return handleApiCall(
      apiCall: () => httpClient.post(AppEndPoint.getPrices),
      fromJson: (json) => GetPricesResponse.fromJson(json),
      validateApi: false,
    );
  }

  Future<Either<Failure, NewsResponse>> news() async {
    return handleApiCall(
      apiCall: () => httpClient.post(AppEndPoint.news),
      fromJson: (json) => NewsResponse.fromJson(json),
      validateApi: false,
    );
  }
}
