import 'package:isar/isar.dart';
import '../core/utils/logger.dart';

class IsarDB {
  static final IsarDB _instance = IsarDB._internal();
  late Isar _isar;

  factory IsarDB() {
    return _instance;
  }

  IsarDB._internal();

  Isar get isar => _isar;

  Future<void> initialize() async {
    try {
      // TODO: Initialize Isar database
      Logger.info('Isar database initialized');
    } catch (e) {
      Logger.error('Error initializing Isar database', e);
      rethrow;
    }
  }

  Future<void> close() async {
    try {
      await _isar.close();
      Logger.info('Isar database closed');
    } catch (e) {
      Logger.error('Error closing Isar database', e);
    }
  }
}
