class AppException implements Exception {
  final String _message;
  final String _prefix;
  AppException([this._message = "", this._prefix = ""]);

  @override
  String toString() {
    return "$_message$_prefix";
  }
}

class NoInternetException extends AppException {
  NoInternetException([String? message])
    : super(message!, "No Internet Connection");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message])
    : super(message!, "You do not have permission to access this");
}

class RequestTimeOutException extends AppException {
  RequestTimeOutException([String? message])
    : super(message!, "Request Time Out");
}

class FetchDataException extends AppException {
  FetchDataException([String? message]) : super(message!, "");
}
