import 'package:alkhawaga/features/about_us/data/models/info_response.dart';
import '../../../../common/consts/typedef.dart';
import '../repositories/about_us_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AboutUsUsecase {
  final AboutUsRepository aboutUsRepository;

  AboutUsUsecase({required this.aboutUsRepository});

  DataResponse<InfoResponse> call() {
    return aboutUsRepository.getInfo();
  }
}
