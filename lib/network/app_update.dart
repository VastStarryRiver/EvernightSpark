import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

import 'api_client.dart';
import 'api_config.dart';

Future<String?> requiredStoreUrl() async {
  const config = ApiConfig();
  if (config.baseUrl.trim().isEmpty) {
    return null;
  }
  final info = await PackageInfo.fromPlatform();
  final localBuild = int.tryParse(info.buildNumber) ?? 0;
  try {
    final body = await ApiClient(config).get(
      '/app/version',
      query: {'platform': Platform.isIOS ? 'ios' : 'android'},
    );
    if (body is! Map) {
      return null;
    }
    final latest = body['latestBuild'];
    final storeUrl = body['storeUrl'];
    final latestBuild = switch (latest) {
      final int value => value,
      final num value => value.toInt(),
      final String value => int.tryParse(value),
      _ => null,
    };
    if (latestBuild == null || storeUrl is! String || storeUrl.isEmpty) {
      return null;
    }
    if (latestBuild > localBuild) {
      return storeUrl;
    }
  } on Object {
    return null;
  }
  return null;
}
