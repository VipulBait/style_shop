class AppExceptions implements Exception {
  final String message;
  final String? prefix;

  const AppExceptions(this.message, [this.prefix]);

  @override
  String toString() => prefix == null ? message : '$prefix$message';
}

class InternetException extends AppExceptions {
  const InternetException([super.message = 'No internet connection.']);
}

class ServerException extends AppExceptions {
  const ServerException([
    super.message = 'The server could not complete the request.',
  ]);
}

class RequestTimeoutException extends AppExceptions {
  const RequestTimeoutException([super.message = 'The request timed out.']);
}

class BadRequestException extends AppExceptions {
  const BadRequestException([super.message = 'The request was invalid.']);
}

class UnauthorizedException extends AppExceptions {
  const UnauthorizedException([super.message = 'Authentication is required.']);
}

class ForbiddenException extends AppExceptions {
  const ForbiddenException([super.message = 'Access is forbidden.']);
}

class NotFoundException extends AppExceptions {
  const NotFoundException([
    super.message = 'The requested item was not found.',
  ]);
}

class ConflictException extends AppExceptions {
  const ConflictException([
    super.message = 'The request conflicts with current data.',
  ]);
}

class TooManyRequestsException extends AppExceptions {
  const TooManyRequestsException([
    super.message = 'Too many requests. Try again shortly.',
  ]);
}

class ServiceUnavailableException extends AppExceptions {
  const ServiceUnavailableException([
    super.message = 'The service is temporarily unavailable.',
  ]);
}

class DataParsingException extends AppExceptions {
  const DataParsingException([
    super.message = 'The server returned invalid data.',
  ]);
}

class UnknownException extends AppExceptions {
  const UnknownException([super.message = 'Something went wrong.']);
}
