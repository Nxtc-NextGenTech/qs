import 'dart:io';

class ApiConstants {
  ApiConstants._(); // Private constructor to prevent instantiation

  static String get baseUrl {
    if (Platform.isAndroid) {
      return "http://10.0.2.2:3000/api"; // Android emulator localhost
    } else if (Platform.isIOS) {
      return "http://192.168.1.40:3000/api"; // iOS emulator (connect to your machine IP)
    } else {
      return "http://localhost:3000/api"; // Fallback for other platforms
    }
  }

  static String get socketUrl {
    if (Platform.isAndroid) {
      return "http://10.0.2.2:3000";
    } else if (Platform.isIOS) {
      return "http://192.168.1.40:3000";
    } else {
      return "http://localhost:3000";
    }
  }
}
