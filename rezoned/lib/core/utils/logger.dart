class Logger {
  static const String _tag = 'ReZoned';

  static void debug(String message) {
    print('[$_tag] DEBUG: $message');
  }

  static void info(String message) {
    print('[$_tag] INFO: $message');
  }

  static void warning(String message) {
    print('[$_tag] WARNING: $message');
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    print('[$_tag] ERROR: $message');
    if (error != null) print('Error: $error');
    if (stackTrace != null) print('StackTrace: $stackTrace');
  }
}
