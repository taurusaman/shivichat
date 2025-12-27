// Utility functions for the app
class Utils {
  static String getInitials(String name) {
    if (name.isEmpty) return '';
    return name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase();
  }
}
