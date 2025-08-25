import 'package:alkhawaga/features/about_us/data/models/info_response.dart';
import '../../../../common/consts/typedef.dart';

abstract class AboutUsRepository {
  DataResponse<InfoResponse> getInfo();
}
