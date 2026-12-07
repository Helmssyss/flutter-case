import 'package:hive_ce/hive.dart' show Box;
import 'package:hive_ce/hive_ce.dart' show Hive;

class SimpleCache<T> {
  SimpleCache(this.boxName);

  final String boxName;
  String? _key;
  Box<T>? box;

  String? get currentKey => _key;
  Iterable<String> get keys => box?.keys.cast<String>() ?? const [];

  Future<void> initCache() async {
    box = Hive.isBoxOpen(boxName)
        ? Hive.box(boxName)
        : await Hive.openBox(boxName);
  }

  Future<void> save({required String key, required T value}) async {
    _key = key;
    await box?.put(key, value);
  }

  T? get({required String key, T? defaultValue}) {
    _key = key;
    final T? data = box?.get(key, defaultValue: defaultValue);
    return data;
  }

  Future<void> delete({required String key}) async {
    _key = null;
    await box?.delete(key);
  }

  Future<void> dispose() async {
    await box?.close();
    box = null;
    _key = null;
  }

  Future<void> saveAll(Map<String, T> entries) async {
    await box?.putAll(entries);
  }

  Future<void> deleteAll(Iterable<String> keys) async {
    await box?.deleteAll(keys);
  }

  Future<void> clear() async {
    await box?.clear();
  }

  List<T> getAll() {
    return box?.values.toList() ?? [];
  }
}
