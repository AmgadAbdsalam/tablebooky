import 'package:firebase_core/firebase_core.dart';


import '../../presentation/resources/strings_manager.dart';
import 'failure.dart';

class ErrorHandler {
  late Failure failure;

  ErrorHandler.handle(dynamic error) {
 if (error is FirebaseException) {
      failure = _handleGeneralFirebaseError(error);
    } else {
      failure = DataSource.DEFAULT.getFailure();
    }
  }
}

/// تحويل أخطاء الـ Auth إلى Failure
// Failure _handleAuthError(FirebaseAuthException error) {
//   switch (error.code) {
//     case 'invalid-email':
//       return DataSource.INVALID_EMAIL.getFailure();
//     case 'user-disabled':
//       return DataSource.USER_DISABLED.getFailure();
//     case 'user-not-found':
//       return DataSource.USER_NOT_FOUND.getFailure();
//     case 'wrong-password':
//       return DataSource.WRONG_PASSWORD.getFailure();
//     case 'email-already-in-use':
//       return DataSource.EMAIL_IN_USE.getFailure();
//     case 'weak-password':
//       return DataSource.WEAK_PASSWORD.getFailure();
//     case 'operation-not-allowed':
//       return DataSource.OPERATION_NOT_ALLOWED.getFailure();
//     case 'too-many-requests':
//       return DataSource.TOO_MANY_REQUESTS.getFailure();
//     default:
//       return DataSource.DEFAULT.getFailure();
//   }
// }

/// أخطاء عامة لأي خدمة Firebase (Firestore, Storage, Messaging..)
Failure _handleGeneralFirebaseError(FirebaseException error) {
  switch (error.code) {
    case 'permission-denied':
      return DataSource.PERMISSION_DENIED.getFailure();
    case 'unavailable':
      return DataSource.SERVICE_UNAVAILABLE.getFailure();
    case 'deadline-exceeded':
      return DataSource.TIMEOUT.getFailure();
    default:
      return DataSource.DEFAULT.getFailure();
  }
}

enum DataSource {
  NO_CONTENT,
  NOT_FOUND,
  CACHE_ERROR,
  INVALID_EMAIL,
  USER_DISABLED,
  USER_NOT_FOUND,
  WRONG_PASSWORD,
  EMAIL_IN_USE,
  WEAK_PASSWORD,
  OPERATION_NOT_ALLOWED,
  TOO_MANY_REQUESTS,
  PERMISSION_DENIED,
  SERVICE_UNAVAILABLE,
  TIMEOUT,
  DEFAULT
}

extension DataSourceExtension on DataSource {
  Failure getFailure() {
    switch (this) {
      case DataSource.USER_DISABLED:
        return Failure(ResponseCode.USER_DISABLED, ResponseMessage.USER_DISABLED);
      case DataSource.USER_NOT_FOUND:
        return Failure(ResponseCode.USER_NOT_FOUND, ResponseMessage.USER_NOT_FOUND);
      case DataSource.WRONG_PASSWORD:
        return Failure(ResponseCode.WRONG_PASSWORD, ResponseMessage.WRONG_PASSWORD);
      case DataSource.EMAIL_IN_USE:
        return Failure(ResponseCode.EMAIL_IN_USE, ResponseMessage.EMAIL_IN_USE);
      case DataSource.WEAK_PASSWORD:
        return Failure(ResponseCode.WEAK_PASSWORD, ResponseMessage.WEAK_PASSWORD);
      case DataSource.OPERATION_NOT_ALLOWED:
        return Failure(ResponseCode.OPERATION_NOT_ALLOWED, ResponseMessage.OPERATION_NOT_ALLOWED);
      case DataSource.TOO_MANY_REQUESTS:
        return Failure(ResponseCode.TOO_MANY_REQUESTS, ResponseMessage.TOO_MANY_REQUESTS);
      case DataSource.PERMISSION_DENIED:
        return Failure(ResponseCode.PERMISSION_DENIED, ResponseMessage.PERMISSION_DENIED);
      case DataSource.SERVICE_UNAVAILABLE:
        return Failure(ResponseCode.SERVICE_UNAVAILABLE, ResponseMessage.SERVICE_UNAVAILABLE);
      case DataSource.TIMEOUT:
        return Failure(ResponseCode.TIMEOUT, ResponseMessage.TIMEOUT);
      case DataSource.DEFAULT:
        return Failure(ResponseCode.DEFAULT, ResponseMessage.DEFAULT);
      case DataSource.NO_CONTENT:
        return Failure(ResponseCode.NO_CONTENT, ResponseMessage.NO_CONTENT);
      case DataSource.NOT_FOUND:
        return Failure(ResponseCode.NOT_FOUND, ResponseMessage.NOT_FOUND);
      case DataSource.CACHE_ERROR:
        return Failure(ResponseCode.CACHE_ERROR, ResponseMessage.CACHE_ERROR);
      case DataSource.INVALID_EMAIL:
        return Failure(ResponseCode.DEFAULT, ResponseMessage.DEFAULT);
    }
  }
}
/// أرقام الأخطاء (يمكنك اختيار أي قيم ثابتة)
class ResponseCode {
  static const int SUCCESS = 200;
  static const int INVALID_EMAIL = -10;
  static const int USER_DISABLED = -11;
  static const int USER_NOT_FOUND = -12;
  static const int WRONG_PASSWORD = -13;
  static const int EMAIL_IN_USE = -14;
  static const int WEAK_PASSWORD = -15;
  static const int OPERATION_NOT_ALLOWED = -16;
  static const int TOO_MANY_REQUESTS = -17;
  static const int PERMISSION_DENIED = -18;
  static const int SERVICE_UNAVAILABLE = -19;
  static const int TIMEOUT = -20;// success with data
  static const int NO_CONTENT = 201; // success with no data (no content)
  static const int BAD_REQUEST = 400; // failure, API rejected request
  static const int UNAUTORISED = 401; // failure, user is not authorised
  static const int FORBIDDEN = 403; //  failure, API rejected request
  static const int INTERNAL_SERVER_ERROR = 500; //// failure, crash in server side
  static const int NOT_FOUND = 404;
  static const int NO_INTERNET_CONNECTION = -6;
  static const int CACHE_ERROR = -5;
  static const int DEFAULT = -7;

}

/// رسائل الأخطاء (يمكن تعديلها أو ربطها بـ AppStrings)
class ResponseMessage {
  static const String INVALID_EMAIL = "صيغة البريد غير صحيحة";
  static const String USER_DISABLED = "تم تعطيل الحساب، تواصل مع الدعم";
  static const String USER_NOT_FOUND = "المستخدم غير موجود";
  static const String WRONG_PASSWORD = "كلمة المرور خاطئة";
  static const String EMAIL_IN_USE = "البريد مستخدم من قبل";
  static const String WEAK_PASSWORD = "كلمة المرور ضعيفة";
  static const String OPERATION_NOT_ALLOWED = "العملية غير مسموح بها";
  static const String TOO_MANY_REQUESTS = "محاولات كثيرة، حاول لاحقًا";
  static const String PERMISSION_DENIED = "صلاحيات غير كافية";
  static const String SERVICE_UNAVAILABLE = "خدمة Firebase غير متوفرة الآن";
  static const String TIMEOUT = "انتهت مهلة الاتصال بالخدمة";
  static const String NO_CONTENT = " لا يوجد بيانات";
  static const String CACHE_ERROR = "   يوجد مشكلة في الكاش";
  static const String NOT_FOUND = "  لا يوجد بيانات";
  static const String DEFAULT = AppStrings.defaultError;
}

class ApiInternalStatus{
  static const int SUCCESS = 0;
  static const int FAILURE = 1;
}