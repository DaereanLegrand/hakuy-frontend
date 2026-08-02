import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../errors/app_error.dart';
import '../utils/app_logger.dart';

final _log = AppLogger('ErrorMapper');

extension ObjectX on Object {
  AppError toAppError() {
    if (this is AppError) return this as AppError;

    if (this is AuthException) {
      final authErr = this as AuthException;
      final code = authErr.code;
      final msg = authErr.message.toLowerCase();

      // [S-CQ-008] Explicit switch on AuthException.code — the catalog comes
      // from gotrue 2.26.0 ErrorCode enum (installed via pubspec.lock) plus the
      // official list at supabase.com/docs/guides/auth/debugging/error-codes.
      // Unknown codes fall through to ServerError (never UnauthorizedError).
      if (code != null) {
        switch (code) {
          case 'over_request_rate_limit':
          case 'over_email_send_rate_limit':
          case 'over_sms_send_rate_limit':
            return const RateLimitError();

          case 'session_not_found':
          case 'session_expired':
          case 'session_missing':
          case 'bad_jwt':
          case 'invalid_jwt':
          case 'refresh_token_not_found':
          case 'refresh_token_already_used':
          case 'user_not_found':
            return const UnauthorizedError();

          case 'invalid_credentials':
            return const ValidationError('credenciales', 'Correo o contraseña inválidos');
          case 'otp_expired':
            return const ValidationError('código', 'El código ha expirado');
          case 'reauthentication_not_valid':
            return const ValidationError('código', 'El código no es válido');
          case 'weak_password':
            return const ValidationError('contraseña', 'La contraseña es muy débil');
          case 'same_password':
            return const ValidationError('contraseña', 'Usa una contraseña diferente');
          case 'user_already_exists':
            return const ValidationError('usuario', 'El usuario ya existe');
          case 'email_exists':
            return const ValidationError('email', 'El correo ya está registrado');
          case 'phone_exists':
            return const ValidationError('teléfono', 'El teléfono ya está registrado');
          case 'email_not_confirmed':
            return const ValidationError('email', 'Confirma tu correo antes de iniciar sesión');
          case 'phone_not_confirmed':
            return const ValidationError('teléfono', 'Confirma tu teléfono antes de iniciar sesión');
          case 'validation_failed':
          case 'bad_json':
          case 'email_address_invalid':
            return const ValidationError('datos', 'Datos inválidos');
          case 'signup_disabled':
            return const ValidationError('registro', 'El registro está deshabilitado');
        }
      }

      if (msg.contains('jwt') || msg.contains('token')) {
        return const UnauthorizedError();
      }
      _log.warn('Unmapped AuthException code: $code', authErr);
      return ServerError(authErr.message);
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
