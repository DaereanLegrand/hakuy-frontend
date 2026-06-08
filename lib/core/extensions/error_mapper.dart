import 'package:supabase_flutter/supabase_flutter.dart';
import '../errors/app_error.dart';

extension ObjectX on Object {
  AppError toAppError() {
    if (this is AppError) return this as AppError;

    if (this is AuthException) {
      final msg = (this as AuthException).message.toLowerCase();
      if (msg.contains('jwt') || msg.contains('token')) {
        return const UnauthorizedError();
      }
      return const UnauthorizedError();
    }

    if (this is PostgrestException) {
      final e = this as PostgrestException;
      final code = e.code ?? '';
      if (code == 'PGRST301') return const UnauthorizedError();
      if (code == '23503') return const ValidationError('data', 'Referencia inválida');
      if (code == '23505') return const ValidationError('data', 'Ya existe');
      if (code == '42501') return const PermissionError();
      if (code.startsWith('28')) return const NetworkError();
      if (code.startsWith('42')) return ServerError(e.message);
      return ServerError(e.message);
    }

    if (this is FormatException) {
      return const ValidationError('data', 'Formato inválido');
    }

    return ServerError(toString());
  }
}
