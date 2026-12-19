import 'package:booktable/data/data_source/local_data_source.dart';
import 'package:booktable/data/mappers.dart';
import 'package:booktable/data/network/failure.dart';


import 'package:dartz/dartz.dart';

import '../../domain/models.dart';
import '../../domain/repository/repository.dart';
import '../data_source/remote_data_source.dart';
import '../network/error_handler.dart';
import '../network/network_info.dart';

class RepositoryImpl implements Repository {
  final NetworkInfo _networkInfo;
  final RemoteDataSource _remoteDataSourceImpl;
  final LocalDataSource localDataSource;


  RepositoryImpl(this._networkInfo, this._remoteDataSourceImpl, this.localDataSource,);

  @override
  Future<Either<Failure, HomeData>> getHomeData() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSourceImpl.getHomeData();
        if (response.status == ApiInternalStatus.SUCCESS) {
          localDataSource.saveDataToCash(response.toDomain());
          return Right(response.toDomain());
        } else {
          return Left(Failure(ApiInternalStatus.FAILURE,
              response.message ?? "business error message"));
        }
      }catch(error){
        return  Left(ErrorHandler.handle(error).failure);
      }
    }else{
      return Left(DataSource.TIMEOUT.getFailure());
    }
  }

}
