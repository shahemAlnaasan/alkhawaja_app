import 'package:alkhawaga/features/about_us/data/models/info_response.dart';
import '../../../../common/consts/typedef.dart';
import '../data_sources/about_us_remote_data_source.dart';
import '../../domain/repositories/about_us_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AboutUsRepository)
class AboutUsRepositoryImp implements AboutUsRepository {
  final AboutUsRemoteDataSource remoteDataSource;

  AboutUsRepositoryImp({required this.remoteDataSource});
  @override
  DataResponse<InfoResponse> getInfo() {
    return remoteDataSource.info();
  }
}
