class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.uri,
  });

  final String message;
  final int? statusCode;
  final Uri? uri;

  @override
  String toString() {
    final code = statusCode == null ? '' : ' (status: $statusCode)';
    final path = uri == null ? '' : ' ${uri.toString()}';
    return 'ApiException: $message$code$path';
  }
}
