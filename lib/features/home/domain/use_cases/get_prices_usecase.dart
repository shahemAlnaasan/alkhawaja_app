import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';

import '../../../../common/consts/typedef.dart';
import '../repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPricesUsecase {
  final HomeRepository homeRepository;

  GetPricesUsecase({required this.homeRepository});

  DataResponse<GetPricesResponse> call() {
    return homeRepository.getPrices();
  }
}
