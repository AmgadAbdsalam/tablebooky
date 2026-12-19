import 'package:booktable/data/data_source/local_data_source.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import '../data/data_source/remote_data_source.dart';
import '../data/network/app_firebase.dart';
import '../data/network/network_info.dart';
import '../data/repository/repositoryImp.dart';
import '../domain/repository/repository.dart';
import '../domain/usecases/home_use_case.dart';

final instance = GetIt.instance;
Future<void> initAppModule() async {



  // network info
  instance.registerLazySingleton<NetworkInfo>(
          () => NetworkInfoImpl(InternetConnection()));

  //app service client
  final FirebaseFirestore di =FirebaseFirestore.instance;
  instance.registerLazySingleton<AppServiceClint>(() => FirebaseAppServiceClint(di));

  // remote data source
  instance.registerLazySingleton<RemoteDataSource>(
          () => RemoteDataSourceImp(instance<AppServiceClint>()));

  // repository
  instance.registerLazySingleton<Repository>(
          () => RepositoryImpl(instance(), instance(),instance()));
  // home use case
  instance.registerLazySingleton<HomeUseCase>(()=>HomeUseCase(instance()));

  // local data source
  instance.registerLazySingleton<LocalDataSource>(()=>LocalDataSourceImpl());
}
Future<void>initHomeModule()async{
  if(!GetIt.I.isRegistered<HomeUseCase>()){
    instance.registerFactory<HomeUseCase>(()=>HomeUseCase(instance<Repository>()));
  }
}