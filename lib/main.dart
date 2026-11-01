import 'package:ethan_sync/ethan_sync.dart';
import 'package:ethan_ui/ethan_ui.dart';
import 'package:flutter/material.dart';
import 'package:stock_compare/app_identity.dart';
import 'package:stock_compare/sync/sync_config.dart';
import 'package:stock_compare/ui/pages/portfolio_page.dart';

void main() {
  const SyncedAppLaunch(
    appName: AppIdentity.displayName,
    syncConfig: buildStockCompareSyncConfig,
    app: StockCompareApp(),
  ).launch();
}

class const StockCompareApp({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppIdentity.displayName,
      theme: ETheme.material3Dark,
      debugShowCheckedModeBanner: false,
      builder: (context, child) => EErrorBanner(
        emailSubject: '${AppIdentity.displayName} error',
        child: child!,
      ),
      home: const PortfolioPage(),
    );
  }
}
