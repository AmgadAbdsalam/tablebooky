import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models.dart';


class MainViewModel extends StateNotifier<MainViewModelState>implements MainViewModelInputs{
  MainViewModel():super(MainViewModelState(0));


  @override
  selectBottomNavigationBarIcon(int selectedIndex) {

    state=state.copyWith(currentIndex:selectedIndex );

  }
}
abstract class MainViewModelInputs{
  selectBottomNavigationBarIcon(int selectedIndex);
}
final mainProvider=StateNotifierProvider<MainViewModel,MainViewModelState>((ref)=>MainViewModel());