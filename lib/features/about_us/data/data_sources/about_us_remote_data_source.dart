import 'package:alkhawaga/features/about_us/data/models/info_response.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/config/endpoints.dart';
import '../../../../core/network/api_handler.dart';
import '../../../../core/network/exceptions.dart';
import '../../../../core/network/http_client.dart';
import 'package:injectable/injectable.dart';

@injectable
class AboutUsRemoteDataSource with ApiHandler {
  final HTTPClient httpClient;

  AboutUsRemoteDataSource({required this.httpClient});

  Future<Either<Failure, InfoResponse>> info() async {
    return handleApiCall(
      apiCall: () => httpClient.post(AppEndPoint.info),
      fromJson: (json) => InfoResponse.fromJson(json),
      validateApi: false,
    );
  }
}
