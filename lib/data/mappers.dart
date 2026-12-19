import 'package:booktable/app/extension.dart';
import 'package:booktable/data/response/response.dart';

import '../domain/models.dart';

extension HomeDataResponseMapper on HomeDataResponse?{
  HomeData toDomain() {
    List<RestaurantData> restaurantData = (this
        ?.data
        ?.map((restaurantDataResponse) => restaurantDataResponse.toDomain()) ??
        const Iterable.empty())
        .cast<RestaurantData>()
        .toList();
        return HomeData(restaurantData);
  }
}
extension RestaurantDataResponseMapper on RestaurantDataResponse?{
  RestaurantData toDomain() {
    return RestaurantData(
        this?.title.orEmpty() ?? '',
        this?.address.orEmpty() ?? '',
        this?.available.orEmpty() ?? '',
        (this?.dates ?? const Iterable.empty()).cast<String>().toList()

    );
  }
}