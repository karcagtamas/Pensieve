// ignore_for_file: constant_identifier_names

import 'package:shared_preferences/shared_preferences.dart';

enum StorageKey {
  AccessToken,
  RefreshToken,
  UserId,
  ClientId,
}

enum StorageType {
  Bool,
  String,
  Int,
}

class StoragePair {
  final String key;
  final StorageType type;

  const StoragePair(this.key, this.type);
}

class StorageHelper {
  static Map<StorageKey, StoragePair> keys = {
    StorageKey.AccessToken:
        const StoragePair("access-token", StorageType.String),
    StorageKey.RefreshToken:
        const StoragePair("refresh-token", StorageType.String),
    StorageKey.UserId: const StoragePair("user-id", StorageType.String),
    StorageKey.ClientId: const StoragePair("client-id", StorageType.String),
  };

  static Future<Object?> getValue(StorageKey storageKey) async {
    final storage = await SharedPreferences.getInstance();
    final pair = keys[storageKey];

    if (pair == null) {
      return null;
    }

    if (pair.type == StorageType.Bool) {
      return storage.getBool(pair.key);
    } else if (pair.type == StorageType.Int) {
      return storage.getInt(pair.key);
    } else if (pair.type == StorageType.String) {
      return storage.getString(pair.key);
    }

    return null;
  }

  static Future<void> setValue(StorageKey storageKey, Object value) async {
    final storage = await SharedPreferences.getInstance();
    final pair = keys[storageKey];

    if (pair == null) {
      return;
    }

    if (pair.type == StorageType.Bool) {
      storage.setBool(pair.key, value as bool);
    } else if (pair.type == StorageType.Int) {
      storage.setInt(pair.key, value as int);
    } else if (pair.type == StorageType.String) {
      storage.setString(pair.key, value as String);
    }
  }

  static Future<void> removeValue(StorageKey storageKey) async {
    final storage = await SharedPreferences.getInstance();
    final pair = keys[storageKey];

    if (pair == null) {
      return;
    }

    storage.remove(pair.key);
  }

  static Future<String?> getAccessToken() async {
    return await getValue(StorageKey.AccessToken) as String?;
  }

  static Future<void> setAccessToken(String value) async {
    await setValue(StorageKey.AccessToken, value);
  }

  static Future<void> removeAccessToken() async {
    await removeValue(StorageKey.AccessToken);
  }

  static Future<String?> getRefreshToken() async {
    return await getValue(StorageKey.RefreshToken) as String?;
  }

  static Future<void> setRefreshToken(String value) async {
    await setValue(StorageKey.RefreshToken, value);
  }

  static Future<void> removeRefreshToken() async {
    await removeValue(StorageKey.RefreshToken);
  }

  static Future<String?> getUserId() async {
    return await getValue(StorageKey.UserId) as String?;
  }

  static Future<void> setUserId(String value) async {
    await setValue(StorageKey.UserId, value);
  }

  static Future<void> removeUserId() async {
    await removeValue(StorageKey.UserId);
  }

  static Future<String?> getClientId() async {
    return await getValue(StorageKey.ClientId) as String?;
  }

  static Future<void> setClientId(String value) async {
    await setValue(StorageKey.ClientId, value);
  }

  static Future<void> removeClientId() async {
    await removeValue(StorageKey.ClientId);
  }
}
