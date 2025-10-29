import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'app_database.dart';

part 'favorites_dao.g.dart';

@DriftAccessor(tables: [Favorites])
class FavoritesDao extends DatabaseAccessor<AppDatabase> with _$FavoritesDaoMixin {
  FavoritesDao(super.db);

  Future<void> addFavorite(FavoriteData movie) =>
      into(favorites).insertOnConflictUpdate(movie);

  Future<void> removeFavorite(int id) =>
      (delete(favorites)..where((tbl) => tbl.id.equals(id))).go();

  Future<List<FavoriteData>> getAllFavorites() => select(favorites).get();

  Stream<List<FavoriteData>> watchFavorites() => select(favorites).watch();

  Future<bool> isFavorite(int id) async {
    final result = await (select(favorites)..where((tbl) => tbl.id.equals(id))).get();
    return result.isNotEmpty;
  }
}

@riverpod
FavoritesDao favoritesDao(FavoritesDaoRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return FavoritesDao(db);
}
