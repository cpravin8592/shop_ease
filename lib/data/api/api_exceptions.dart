abstract class APIExceptions {
  final String title, message;

  const APIExceptions({required this.title, required this.message});

  @override
  String toString() {
    return "Title : $title, Message : $message";
  }
}

class NetworkException extends APIExceptions {
  NetworkException({required super.message}) : super(title: "No internet");
}

class OtherException extends APIExceptions {
  OtherException({required super.title,required super.message});
}
