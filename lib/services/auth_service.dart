class AuthService {
  static int? patientId;
  static String? patientName;
  static bool isLoggedIn = false;

  static void logout() {
    patientId = null;
    isLoggedIn = false;
  }
}
