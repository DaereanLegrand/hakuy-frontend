// [OPT-010] Centralized error hierarchy
sealed class AppError {
  const AppError();
  String get message;
  String? get code;
}

class NetworkError extends AppError {
  const NetworkError([this.original]);
  final Object? original;
  @override
  String get message => 'Sin conexión. Revisa tu internet.';
  @override
  String? get code => 'network';
}

class UnauthorizedError extends AppError {
  const UnauthorizedError();
  @override
  String get message => 'Sesión expirada. Inicia sesión de nuevo.';
  @override
  String? get code => 'unauthorized';
}

class ServerError extends AppError {
  const ServerError([this.detail]);
  final String? detail;
  @override
  String get message => detail ?? 'Algo salió mal. Intenta de nuevo.';
  @override
  String? get code => 'server';
}

class ValidationError extends AppError {
  const ValidationError(this.field, this.issue);
  final String field;
  final String issue;
  @override
  String get message => '$field: $issue';
  @override
  String? get code => 'validation';
}

class PermissionError extends AppError {
  const PermissionError();
  @override
  String get message => 'No tienes permiso para hacer esto.';
  @override
  String? get code => 'permission';
}

class RateLimitError extends AppError {
  const RateLimitError([this.retryAfter]);
  final Duration? retryAfter;
  @override
  String get message => retryAfter != null
      ? 'Demasiados intentos. Intenta de nuevo en ${retryAfter!.inMinutes} minutos.'
      : 'Demasiados intentos. Intenta de nuevo más tarde.';
  @override
  String? get code => 'rate_limit';
}

class NotFoundError extends AppError {
  const NotFoundError(this.resource);
  final String resource;
  @override
  String get message => '$resource no encontrado.';
  @override
  String? get code => 'not_found';
}

/// Billing is unavailable in this build (no RevenueCat key configured).
class NotConfiguredError extends AppError {
  const NotConfiguredError();
  @override
  String get message => 'Las compras no están disponibles en esta compilación.';
  @override
  String? get code => 'not_configured';
}
