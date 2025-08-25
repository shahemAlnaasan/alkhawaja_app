import 'package:alkhawaga/features/home/data/models/get_news_response.dart';
import '../../../../common/consts/typedef.dart';
import '../repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetNewsUsecase {
  final HomeRepository homeRepository;

  GetNewsUsecase({required this.homeRepository});

  DataResponse<NewsResponse> call() {
    return homeRepository.getNews();
  }
}
