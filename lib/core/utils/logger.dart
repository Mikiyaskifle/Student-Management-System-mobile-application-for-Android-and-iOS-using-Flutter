import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

final loggerProvider = Provider<Logger>((ref) {
  return Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
    level: Level.debug,
  );
});

class LoggerObserver extends ProviderObserver {
  final Logger _logger = Logger();

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    _logger.d(
      'Provider Updated: ${provider.name ?? provider.runtimeType}',
      error: 'Previous: $previousValue, New: $newValue',
    );
  }

  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    _logger.d('Provider Added: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    _logger.d('Provider Disposed: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    _logger.e(
      'Provider Error: ${provider.name ?? provider.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
  }
}

class AppLogger {
  static final Logger _logger = Logger();

  static void verbose(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.v(message, error: error, stackTrace: stackTrace);
  }

  static void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  static void info(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  static void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  static void fatal(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.wtf(message, error: error, stackTrace: stackTrace);
  }

  static void logNetworkRequest({
    required String method,
    required String url,
    Map<String, dynamic>? headers,
    dynamic body,
    int? statusCode,
    dynamic response,
    Duration? duration,
  }) {
    _logger.i(
      'Network Request',
      error: {
        'method': method,
        'url': url,
        'headers': headers,
        'body': body,
        'statusCode': statusCode,
        'response': response,
        'duration': duration?.inMilliseconds,
      },
    );
  }

  static void logAnalyticsEvent({
    required String eventName,
    Map<String, dynamic>? parameters,
  }) {
    _logger.d(
      'Analytics Event: $eventName',
      error: parameters,
    );
  }

  static void logUserAction({
    required String action,
    required String userId,
    Map<String, dynamic>? metadata,
  }) {
    _logger.i(
      'User Action: $action',
      error: {
        'userId': userId,
        'metadata': metadata,
      },
    );
  }

  static void logError({
    required String context,
    required dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? additionalInfo,
  }) {
    _logger.e(
      'Error in $context',
      error: {
        'error': error.toString(),
        'stackTrace': stackTrace?.toString(),
        'additionalInfo': additionalInfo,
      },
    );
  }

  static void logPerformance({
    required String operation,
    required Duration duration,
    Map<String, dynamic>? metadata,
  }) {
    if (duration.inMilliseconds > 100) {
      _logger.w(
        'Performance Warning: $operation took ${duration.inMilliseconds}ms',
        error: metadata,
      );
    } else {
      _logger.d(
        'Performance: $operation took ${duration.inMilliseconds}ms',
        error: metadata,
      );
    }
  }
}