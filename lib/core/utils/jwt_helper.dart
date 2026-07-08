import 'dart:convert';

class JwtHelper {
  static Map<String, dynamic>? decodeToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));

      return jsonDecode(decoded) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  static String? getRole(String token) {
    final payload = decodeToken(token);
    if (payload == null) return null;

    return payload[
    'http://schemas.microsoft.com/ws/2008/06/identity/claims/role'];
  }
}