import 'package:booktable/domain/models.dart';

import '../network/error_handler.dart';

const cashHomeKey='cashHomeKey';
const cashHomeInterval = 60 * 1000;
abstract class LocalDataSource{
  HomeData getData();
saveDataToCash(HomeData homeData);
}
class LocalDataSourceImpl  implements LocalDataSource{
  LocalDataSourceImpl();
  Map<String,CashItems> cashMap={};

  @override
  HomeData getData() {

    CashItems? cachedItem = cashMap[cashHomeKey];

    if (cachedItem != null && cachedItem.isValid(cashHomeInterval)) {
      // return the response from cache
      return cachedItem.data;
    } else {
      // return an error that cache is not there or its not valid
      throw ErrorHandler.handle(DataSource.CACHE_ERROR);
    }
  }

  @override
  saveDataToCash(HomeData homeData) {
    cashMap[cashHomeKey]=CashItems(homeData);
  }


}
class CashItems{
  dynamic data;
  int cashTime=DateTime.now().millisecondsSinceEpoch;
  CashItems(this.data);
}
extension CachedItemExtension on CashItems {
  bool isValid(int expirationTimeInMillis) {
    int currentTimeInMillis = DateTime.now().millisecondsSinceEpoch;

    bool isValid = currentTimeInMillis - cashTime <= expirationTimeInMillis;
    // expirationTimeInMillis -> 60 sec
    // currentTimeInMillis -> 1:00:00
    // cacheTime -> 12:59:30
    // valid -> till 1:00:30
    return isValid;
  }
}