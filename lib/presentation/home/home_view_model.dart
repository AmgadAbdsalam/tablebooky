

import 'package:booktable/app/app_state.dart';
import 'package:booktable/app/di.dart';
import 'package:booktable/data/data_source/local_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../domain/models.dart';
import '../../domain/usecases/home_use_case.dart';

class HomeViewModel extends StateNotifier<HomeViewModelState> implements HomeViewModelInputs{

  final HomeUseCase homeUseCase;
  final LocalDataSource localDataSource;
  final Ref ref;
  HomeViewModel(this.homeUseCase, this.localDataSource, this.ref):super(HomeViewModelState(true, false,[],));


  @override
  setItemsHorizontal() {
    state=state.copyWith(isItemHorizonal: true,isItemVertical: false);
  }

  @override
  setItemsVertical() {
    state=state.copyWith(isItemHorizonal: false,isItemVertical: true);

  }

  @override
  getHomeData() async{
    try{
      state=state.copyWith(restaurantData: localDataSource.getData().data);
    }catch(error){
      print('lllllllllllllllll');
      ref.read(flowStateMangerProvider.notifier).setLoading();
      ( await  homeUseCase.execute(0)).fold(
              (failure){
                print('fffffffffffffff');
                print(failure.message);
                ref.read(flowStateMangerProvider.notifier).setError();

              },
              (homeResponse){
                print('ddddddddd');
            print(homeResponse.data);
            ref.read(flowStateMangerProvider.notifier).setData();
            state=state.copyWith(restaurantData:homeResponse.data );
          });
    }}



}
abstract class HomeViewModelInputs{
  setItemsHorizontal();
  setItemsVertical();
  getHomeData();
}

final homeProvider=StateNotifierProvider<HomeViewModel,HomeViewModelState>((ref)=>HomeViewModel(instance(),instance(),ref));