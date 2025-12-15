/// Represents errors that occur on a remote server.
class ServerException implements Exception {
  final String message;

  ServerException({this.message = 'Ocurrió un error en el servidor.'});
}

/// Represents errors that occur when there is no network connection.
class NetworkException implements Exception {
  final String message;

  NetworkException({this.message = 'No se pudo conectar a la red. Revisa tu conexión a internet.'});
}

/// Represents errors related to the local database.
class CacheException implements Exception {
  final String message;

  CacheException({this.message = 'Ocurrió un error con la base de datos local.'});
}

/// Represents a generic failure in an operation.
class GeneralException implements Exception {
  final String message;

  GeneralException({this.message = 'Ocurrió un error inesperado.'});
}
