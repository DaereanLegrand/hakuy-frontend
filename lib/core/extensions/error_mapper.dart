import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../errors/app_error.dart';

extension ObjectX on Object {
  AppError toAppError() {
    if (this is AppError) return this as AppError;

    if (this is AuthException) {
      final authErr = this as AuthException;
      final code = authErr.code;
      final msg = authErr.message.toLowerCase();

      if (code == 'over_request_rate_limit' ||
          code == 'over_email_send_rate_limit' ||
          code == 'over_sms_send_rate_limit') {
        return const RateLimitError();
      }
      if (code == 'invalid_credentials') {
        return const ValidationError('credenciales', 'Correo o contraseña inválidos');
      }
      if (code == 'otp_expired') {
        return const ValidationError('código', 'El código ha expirado');
      }
      if (msg.contains('jwt') || msg.contains('token')) {
        debugPrint('[JUEGA][AUTH] AuthException with jwt/token — code: ${authErr.code}, message: ${authErr.message}');
        return const UnauthorizedError();
      }
      debugPrint('[JUEGA][AUTH] unhandled AuthException — code: ${authErr.code}, message: ${authErr.message}');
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

    if (this is SocketException || this is HttpException) {
      return const NetworkError();
    }

    return ServerError(toString());
  }
}
