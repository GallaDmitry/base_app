import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart';

/// A repository class for handling local data storage using the Sembast package.
class LocalStorageRepository {
  final Database db;
  final store = StoreRef.main();

  /// Constructs a [LocalStorageRepository] with the given [Database] instance.
  ///
  /// - Parameters:
  ///   - db: The Sembast [Database] instance to use for local data storage.
  LocalStorageRepository(this.db);

  /// Creates a Sembast database with the given [filename].
  ///
  /// - Parameters:
  ///   - filename: The name of the database file.
  /// - Returns: A [Future] that resolves to the created [Database].
  static Future<Database> createDatabase(String filename) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    return databaseFactoryIo.openDatabase('${appDocDir.path}/$filename');
  }

  /// Creates a default instance of [LocalStorageRepository].
  ///
  /// - Returns: A [Future] that resolves to the created [LocalStorageRepository].
  static Future<LocalStorageRepository> makeDefault() async {
    return LocalStorageRepository(await createDatabase('local_data.db'));
  }

  static const String settingsKey = 'settings_key';

  /// Saves a value with the given [key] in the local database.
  ///
  /// - Parameters:
  ///   - key: The key under which to store the value.
  ///   - value: The value to store.
  /// - Returns: A [Future] that completes when the value is saved.
  Future<void> saveWithKey(String key, dynamic value) async {
    await store.record(key).put(db, value);
  }

  /// Retrieves a value with the given [key] from the local database.
  ///
  /// - Parameters:
  ///   - key: The key of the value to retrieve.
  /// - Returns: A [Future] that resolves to the retrieved value.
  Future<dynamic> getWithKey(String key) async {
    return store.record(key).get(db);
  }
}

final localStorageRepositoryProvider =
    FutureProvider((ref) => LocalStorageRepository.makeDefault());
