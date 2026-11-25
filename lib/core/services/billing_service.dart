import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kDebugMode, TargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;

import '../errors/app_error.dart';
import '../utils/app_logger.dart';

final _log = AppLogger('RevenueCat');

/// The single cosmetic microtransaction Hakuy sells.
///
/// One one-time (non-consumable) product unlocks the cosmetic tail styles
/// ([TrailStyle.saber] and [TrailStyle.pulse]). The free style ([TrailStyle.fire])
/// needs no entitlement. Product id and entitlement id are constants so the
/// store console, the RevenueCat dashboard and this code cannot drift.
abstract final class HakuyPurchase {
  /// Store/RevenueCat product identifier (one-time, non-consumable).
  static const String productId = 'hakuy_tail_pack';

  /// RevenueCat entitlement identifier the purchase grants.
  static const String entitlementId = 'tail_pack';
}

/// Build-time RevenueCat public SDK keys, injected via `--dart-define`.
///
/// RevenueCat is per-platform keyed: iOS uses an `appl_…` key, Android a
/// `goog_…` key, and local/debug builds can use the Test Store key. All are
/// public by design (they cannot mint purchases) but are never hardcoded — a
/// build with none runs in stub mode (purchase UI disabled).
const String revenueCatSdkKeyApple = String.fromEnvironment(
  'REVENUECAT_PUBLIC_SDK_KEY_APPLE',
  defaultValue: '',
);
const String revenueCatSdkKeyGoogle = String.fromEnvironment(
  'REVENUECAT_PUBLIC_SDK_KEY_GOOGLE',
  defaultValue: '',
);
const String revenueCatTestStoreKey = String.fromEnvironment(
  'REVENUECAT_TEST_STORE_KEY',
  defaultValue: '',
);

/// The public SDK key for the current build, or `''` (stub mode).
///
/// A Test Store key is only ever used in a debug build (RevenueCat's SDK
/// refuses it in release), so a release build always uses the real store key.
String revenueCatPublicSdkKey() {
  if (kDebugMode && revenueCatTestStoreKey.isNotEmpty) {
    return revenueCatTestStoreKey;
  }
  switch (defaultTargetPlatform) {
    case TargetPlatform.iOS:
      return revenueCatSdkKeyApple;
    case TargetPlatform.android:
      return revenueCatSdkKeyGoogle;
    default:
      return '';
  }
}

/// A purchasable product's display metadata (SDK-agnostic).
class RcProduct {
  const RcProduct({
    required this.id,
    required this.priceString,
    required this.price,
    required this.currencyCode,
  });

  final String id;
  final String priceString;
  final double price;
  final String currencyCode;
}

/// Seam over `purchases_flutter` so screens never import the plugin and tests
/// can inject a fake driver.
abstract class BillingDriver {
  Future<bool> isConfigured();
  Future<Set<String>> activeEntitlements();
  Future<Map<String, RcProduct>> products(List<String> productIds);
  Future<void> purchase(String productId);
  Future<void> restore();
  Future<void> logIn(String appUserId);
  Future<void> logOut();
}

/// Real driver over `purchases_flutter`.
class PurchasesDriver implements BillingDriver {
  @override
  Future<bool> isConfigured() => rc.Purchases.isConfigured;

  @override
  Future<Set<String>> activeEntitlements() async {
    final info = await rc.Purchases.getCustomerInfo();
    return info.entitlements.active.keys.toSet();
  }

  @override
  Future<Map<String, RcProduct>> products(List<String> productIds) async {
    final products = await rc.Purchases.getProducts(productIds);
    return {
      for (final p in products)
        p.identifier: RcProduct(
          id: p.identifier,
          priceString: p.priceString,
          price: p.price,
          currencyCode: p.currencyCode,
        ),
    };
  }

  @override
  Future<void> purchase(String productId) async {
    final products = await rc.Purchases.getProducts([productId]);
    if (products.isEmpty) {
      throw const NotFoundError('RevenueCat product');
    }
    final result = await rc.Purchases.purchase(
      rc.PurchaseParams.storeProduct(products.first),
    );
    _log.info(
      'purchase succeeded: '
      '${result.storeTransaction.transactionIdentifier}',
    );
  }

  @override
  Future<void> restore() async {
    final info = await rc.Purchases.restorePurchases();
    _log.info('restore succeeded: ${info.activeSubscriptions}');
  }

  @override
  Future<void> logIn(String appUserId) => rc.Purchases.logIn(appUserId);

  @override
  Future<void> logOut() => rc.Purchases.logOut();
}

/// RevenueCat facade for Hakuy's one cosmetic microtransaction.
///
/// Two modes, chosen by whether a public SDK key is present:
///  * **stub** — no key: `isPurchasable` is false, `hasTailPack` is false,
///    `purchase()` throws [NotConfiguredError]. Screens render a disabled CTA.
///  * **configured** — every call delegates to the [BillingDriver].
///
/// `Purchases.configure` itself lives in `main.dart` (it must run once, before
/// any call); this service only reads state and starts transactions.
class BillingService {
  BillingService({BillingDriver? driver, String? apiKey})
      : _driver = driver ?? PurchasesDriver(),
        _apiKey = apiKey ?? revenueCatPublicSdkKey() {
    if (_apiKey.isEmpty) {
      _log.warn(
        'stub mode: no REVENUECAT_PUBLIC_SDK_KEY_APPLE|_GOOGLE (or '
        'REVENUECAT_TEST_STORE_KEY) dart-define — purchase UI is disabled.',
      );
    }
  }

  final BillingDriver _driver;
  final String _apiKey;

  /// Whether this build carries a RevenueCat key (false = stub mode).
  bool get isPurchasable => _apiKey.isNotEmpty;

  Future<bool> isConfigured() async =>
      _apiKey.isEmpty ? false : _driver.isConfigured();

  /// The one product, resolved for display; empty in stub mode or when the
  /// store has not published it yet.
  Future<RcProduct?> product() async {
    if (_apiKey.isEmpty) return null;
    final all = await _driver.products(const [HakuyPurchase.productId]);
    return all[HakuyPurchase.productId];
  }

  /// Whether the rider already owns the cosmetic pack.
  Future<bool> hasTailPack() async {
    if (_apiKey.isEmpty) return false;
    final active = await _driver.activeEntitlements();
    return active.contains(HakuyPurchase.entitlementId);
  }

  /// Buys the cosmetic pack. Throws [NotConfiguredError] in stub mode and
  /// [NotFoundError] when the product is not published.
  Future<void> purchase() async {
    if (_apiKey.isEmpty) throw NotConfiguredError();
    await _driver.purchase(HakuyPurchase.productId);
  }

  Future<void> restore() async {
    if (_apiKey.isEmpty) {
      _log.warn('stub mode: restore() skipped.');
      return;
    }
    await _driver.restore();
  }

  /// Ties RevenueCat's customer to the Supabase user id, so the server webhook
  /// can map a purchase back to a profile. Best-effort: sign-in must not fail
  /// because billing is unavailable.
  Future<void> identify(String appUserId) async {
    if (_apiKey.isEmpty) return;
    try {
      await _driver.logIn(appUserId);
    } catch (e, st) {
      _log.warn('logIn($appUserId) failed', e, st);
    }
  }

  Future<void> logOut() async {
    if (_apiKey.isEmpty) return;
    try {
      await _driver.logOut();
    } catch (e, st) {
      _log.warn('logOut failed', e, st);
    }
  }
}

/// App-wide billing service. Tests override this provider with a fake driver.
final billingServiceProvider = Provider<BillingService>((ref) {
  return BillingService();
});

/// Whether the cosmetic pack is owned; drives the tail-style picker's locked
/// state. Empty/`false` in stub mode.
final tailPackOwnedProvider = FutureProvider<bool>((ref) {
  return ref.read(billingServiceProvider).hasTailPack();
});
