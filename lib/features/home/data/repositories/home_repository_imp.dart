import 'package:alkhawaga/features/home/data/models/get_news_response.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';

import '../../../../common/consts/typedef.dart';
import '../data_sources/home_remote_data_source.dart';
import '../../domain/repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImp implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImp({required this.remoteDataSource});

  @override
  DataResponse<GetPricesResponse> getPrices() {
    return remoteDataSource.currencies();
  }

  @override
  DataResponse<NewsResponse> getNews() {
    return remoteDataSource.news();
  }
}
