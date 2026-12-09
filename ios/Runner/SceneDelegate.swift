import CoreLocation
import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)

    guard let controller = window?.rootViewController as? FlutterViewController else { return }

    let channel = FlutterMethodChannel(
      name: "com.qallariy.hakuy/location",
      binaryMessenger: controller.binaryMessenger
    )

    channel.setMethodCallHandler { (call, result) in
      switch call.method {
      case "start":
        LocationService.shared.start()
        result(nil)
      case "stop":
        LocationService.shared.stop()
        result(nil)
      case "getPositions":
        result(LocationService.shared.getAndClearPositions())
      case "getRecoveryPositions":
        result(LocationService.shared.getRecoveryPositions())
      case "stopAndGetPositions":
        result(LocationService.shared.stopAndGetPositions())
      case "clear":
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    // [ALLC-SEC-001] Device-integrity probe for the AlleyCat anti-cheat gate.
    // UIScene owns the window/FlutterViewController, so the channel must be
    // registered here (AppDelegate's `window` is nil at launch with scenes).
    let integrityChannel = FlutterMethodChannel(
      name: "com.qallariy.hakuy/integrity",
      binaryMessenger: controller.binaryMessenger
    )
    integrityChannel.setMethodCallHandler { (call, result) in
      if call.method == "getIntegrityReport" {
        result(LocationIntegrity.report())
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
