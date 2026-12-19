class Failure {
  final int code; // 200, 201, 400, 303..500 and so on
  final String message; // error , success

  Failure(this.code, this.message);
}