class StorageService {
  final Map<String, dynamic> _store = {};

  void save(String key, dynamic value) => _store[key] = value;
}
