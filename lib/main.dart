import 'package:ethan_sync/ethan_sync.dart';
import 'package:stock_compare/app_identity.dart';
import 'package:stock_compare/sync/sync_config.dart';
import 'package:stock_compare/ui/pages/portfolio_page.dart';

void main() {
  const SyncedAppLaunch(
    appName: AppIdentity.displayName,
    syncConfig: buildStockCompareSyncConfig,
    home: PortfolioPage(),
  ).launch();
}
