import 'dart:io';

import 'package:ethan_sync/ethan_sync.dart';
import 'package:ethan_utils/ethan_utils.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stocks/sync/powersync_schema.dart';
import 'package:stocks/ui/pages/portfolio_page.dart';

const _log = ELogger('StocksSync');

// Keeps the on-device PowerSync file and its saved path key from before the
// rename, so installs keep their local data and queued uploads.
const _legacyDatabaseStem = 'stock_compare';

void main() {
  SyncedAppLaunch(
    appName: 'Stocks',
    syncConfig: (preferences) => DotEnvSyncBootstrap.build(
      databasePath: () => _resolveApplicationSupportDbPath(preferences),
      appName: 'stocks',
      localDatabaseStem: _legacyDatabaseStem,
      powersyncPort: 8088,
      postgrestPort: 3011,
      schema: stocksSchema,
      upload: UploadSettings(
        strategy: TieredBatchUploadStrategy(
          dependencies: const {'comparison_views': {}},
        ),
      ),
      onSyncError: _log.warn,
    ),
    home: const PortfolioPage(),
  ).launch();
}

Future<String> _resolveApplicationSupportDbPath(
  SharedPreferences preferences,
) async {
  const pathKey = '${_legacyDatabaseStem}_powersync_database_path';
  const fileName = '${_legacyDatabaseStem}_powersync.db';
  final cachedPath = preferences.getString(pathKey);
  if (cachedPath != null &&
      cachedPath.endsWith(fileName) &&
      !cachedPath.contains('/Documents/') &&
      Directory(p.dirname(cachedPath)).existsSync()) {
    return cachedPath;
  }
  final supportDirectory = await getApplicationSupportDirectory();
  await supportDirectory.create(recursive: true);
  final databasePath = p.join(supportDirectory.path, fileName);
  await preferences.setString(pathKey, databasePath);
  return databasePath;
}
