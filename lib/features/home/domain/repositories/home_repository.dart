import 'package:alkhawaga/features/home/data/models/get_news_response.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';

import '../../../../common/consts/typedef.dart';

abstract class HomeRepository {
  DataResponse<GetPricesResponse> getPrices();
  DataResponse<NewsResponse> getNews();
}
