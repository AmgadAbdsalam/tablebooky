// main state
import 'package:booktable/data/response/response.dart';

class MainViewModelState {
  final int currentIndex;

  MainViewModelState(this.currentIndex);

  MainViewModelState copyWith({int? currentIndex}) {
    return MainViewModelState(currentIndex ?? this.currentIndex);
  }
}

// home state
class HomeViewModelState {
  final bool isItemHorizonal;
  final bool isItemVertical;
  final List<RestaurantData> restaurantData;


  HomeViewModelState(
    this.isItemHorizonal,
    this.isItemVertical,
    this.restaurantData,

  );

  HomeViewModelState copyWith({
    bool? isItemHorizonal,
    bool? isItemVertical,
    List<RestaurantData>? restaurantData,

  }) {
    return HomeViewModelState(
      isItemHorizonal ?? this.isItemHorizonal,
      isItemVertical ?? this.isItemVertical,
      restaurantData ?? this.restaurantData,
    );
  }
}
class RestaurantData {
  String title;
  String address;
  String available;
  List<String> dates;

  RestaurantData(this.title, this.address, this.available,this.dates);
}

class HomeData {
  List<RestaurantData> data;
  HomeData(this.data);
}

// profile state
class ProfileViewModelState {
  final String name;
  final String phone;
  final String email;
  final String avatarUrl;
  final int savingsAmount;

  const ProfileViewModelState({
    this.name = '',
    this.phone = '',
    this.email = '',
    this.avatarUrl = '',
    this.savingsAmount = 20,
  });

  ProfileViewModelState copyWith({
    String? name,
    String? phone,
    String? email,
    String? avatarUrl,
    int? savingsAmount,
  }) {
    return ProfileViewModelState(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      savingsAmount: savingsAmount ?? this.savingsAmount,
    );
  }
}

//

// book table model
class BookTableModelState {
  final int currentImageIndex;
  final bool isDescriptionExpanded;
  final DateTime? selectedDate;
  final String? selectedTime;
  final int? selectedPeople;

  const BookTableModelState({
    this.currentImageIndex = 0,
    this.isDescriptionExpanded = false,
    this.selectedDate,
    this.selectedTime,
    this.selectedPeople,
  });

  BookTableModelState copyWith({
    int? currentImageIndex,
    bool? isDescriptionExpanded,
    DateTime? selectedDate,
    String? selectedTime,
    int? selectedPeople,
  }) {
    return BookTableModelState(
      currentImageIndex: currentImageIndex ?? this.currentImageIndex,
      isDescriptionExpanded:
          isDescriptionExpanded ?? this.isDescriptionExpanded,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      selectedPeople: selectedPeople ?? this.selectedPeople,
    );
  }
}

// flow state manager
class FlowStateModel {
  final bool isLoading;
  final bool hasData;
  final bool hasError;

  FlowStateModel(this.isLoading, this.hasData, this.hasError);

  FlowStateModel copyWith({bool? isLoading, bool? hasData, bool? hasError}) {
    return FlowStateModel(
      isLoading ?? this.isLoading,
      hasData ?? this.hasData,
      hasError ?? this.hasError,
    );
  }
}
