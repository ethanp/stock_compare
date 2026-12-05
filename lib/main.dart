import 'package:ethan_sync/ethan_sync.dart';
import 'package:stocks/app_identity.dart';
import 'package:stocks/sync/sync_config.dart';
import 'package:stocks/ui/pages/portfolio_page.dart';

void main() {
  const SyncedAppLaunch(
    appName: AppIdentity.displayName,
    syncConfig: buildStocksSyncConfig,
    home: PortfolioPage(),
  ).launch();
}
