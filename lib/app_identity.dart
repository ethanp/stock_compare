/// Single source of truth for product / sync identity.
abstract final class AppIdentity() {
  static const syncAppName = 'stocks';
  /// Keeps the on-device PowerSync file and its saved path key from before
  /// the rename, so installs keep their local data and queued uploads.
  static const localDatabaseStem = 'stock_compare';

  static const displayName = 'Stocks';
}
