class SessionService {
  static Map<String, dynamic>? usuarioActual;

  static void login(Map<String, dynamic> usuario) {
    usuarioActual = usuario;
  }

  static void logout() {
    usuarioActual = null;
  }

  static bool get isLogged => usuarioActual != null;
}