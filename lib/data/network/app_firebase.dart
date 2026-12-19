import 'dart:developer';

import 'package:booktable/app/constant.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Constant;

import '../response/response.dart';

abstract class AppServiceClint{
Future<HomeDataResponse>getHomeData();
}
class FirebaseAppServiceClint implements AppServiceClint{
  final FirebaseFirestore _firestore;
  FirebaseAppServiceClint(this._firestore);
  @override
  Future<HomeDataResponse> getHomeData() async{
    late HomeDataResponse value;
    try {
      final doc = await _firestore.collection(Constant.homeCollection).
      doc(Constant.homeDocumentId).get();
      if(!doc.exists)throw StateError('doc not found');
      value=HomeDataResponse.fromJson(doc.data()!);
    }  catch(e){
      log(e.toString());
      rethrow;
    }
    return value;
  }

}
