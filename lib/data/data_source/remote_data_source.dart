import 'package:booktable/data/response/response.dart';

import '../network/app_firebase.dart';

abstract class RemoteDataSource{
  Future<HomeDataResponse> getHomeData();
}
class RemoteDataSourceImp implements RemoteDataSource{
  AppServiceClint appServiceClint;
  RemoteDataSourceImp(this.appServiceClint);
  @override
  Future<HomeDataResponse> getHomeData() async{
    return await appServiceClint.getHomeData();
  }
}