import CoreLocation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // [ALLC-SEC-001] Device-integrity probe for the AlleyCat anti-cheat gate.
    registerIntegrityChannel()

    // [TRACK-030] Flush pending positions on terminate
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleAppWillTerminate),
      name: UIApplication.willTerminateNotification,
      object: nil
    )

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  @objc func handleAppWillTerminate() {
    LocationService.shared.flushToFile()
  }

  // [ALLC-SEC-001] Exposes jailbreak / software-simulation / debug signals to
  // Dart. Client signals only — the database is the authority.
  private func registerIntegrityChannel() {
    guard let controller = window?.rootViewController as? FlutterViewController else {
      return
    }
    let channel = FlutterMethodChannel(
      name: "com.qallariy.hakuy/integrity",
      binaryMessenger: controller.binaryMessenger)
    channel.setMethodCallHandler { call, result in
      if call.method == "getIntegrityReport" {
        result(LocationIntegrity.report())
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }
}

enum LocationIntegrity {
  static func report() -> [String: Any] {
    return [
      "platform": "ios",
      "isEmulator": isSimulator(),
      "isRooted": isJailbroken(),
      "isMockLocationAllowed": LocationService.shared.lastLocationIsSimulated(),
      "isDeveloperOptionsEnabled": false,
      "isAdbEnabled": false,
      "isDebuggable": isDebuggable(),
      "isFromPlayStore": isFromAppStore(),
      "mockLocationApps": [String](),
    ]
  }

  private static func isSimulator() -> Bool {
    #if targetEnvironment(simulator)
    return true
    #else
    return false
    #endif
  }

  private static func isDebuggable() -> Bool {
    #if DEBUG
    return true
    #else
    return false
    #endif
  }

  private static func isFromAppStore() -> Bool {
    // A receipt file exists only for App Store / TestFlight installs.
    return Bundle.main.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"
      || FileManager.default.fileExists(
        atPath: Bundle.main.appStoreReceiptURL?.path ?? "")
  }

  private static func isJailbroken() -> Bool {
    #if targetEnvironment(simulator)
    return false
    #else
    let suspiciousPaths = [
      "/Applications/Cydia.app",
      "/Library/MobileSubstrate/MobileSubstrate.dylib",
      "/bin/bash",
      "/usr/sbin/sshd",
      "/etc/apt",
      "/private/var/lib/apt/",
      "/private/var/lib/cydia",
      "/private/var/stash",
      "/usr/bin/ssh",
    ]
    for path in suspiciousPaths where FileManager.default.fileExists(atPath: path) {
      return true
    }
    if let url = URL(string: "cydia://package/com.example.package"),
       UIApplication.shared.canOpenURL(url) {
      return true
    }
    // Sandbox escape: a non-jailbroken app cannot write outside its container.
    let testPath = "/private/" + UUID().uuidString
    do {
      try "jailbreak-test".write(toFile: testPath, atomically: true, encoding: .utf8)
      try FileManager.default.removeItem(atPath: testPath)
      return true
    } catch {
      return false
    }
    #endif
  }
}

// ── Native Background Location Service ────────────────────────

class LocationService: NSObject, CLLocationManagerDelegate {
    static let shared = LocationService()

    private let manager = CLLocationManager()
    private let queue = DispatchQueue(label: "com.qallariy.hakuy.location")
    private var positions: [[String: Any]] = []
    private let fileURL: URL

    // [ALLC-SEC-001] Last fix, used to read `isSimulatedBySoftware` (iOS 15+).
    private(set) var lastLocation: CLLocation?

    func lastLocationIsSimulated() -> Bool {
        guard let loc = lastLocation else { return false }
        if #available(iOS 15.0, *) {
            return loc.sourceInformation?.isSimulatedBySoftware ?? false
        }
        return false
    }

    override init() {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        fileURL = docs.appendingPathComponent("tracking_positions.json")
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBestForNavigation
        manager.distanceFilter = kCLDistanceFilterNone
        manager.activityType = .fitness
        manager.allowsBackgroundLocationUpdates = true
        manager.pausesLocationUpdatesAutomatically = false
        manager.showsBackgroundLocationIndicator = true
    }

    func start() {
        queue.async { [weak self] in
            guard let self = self else { return }
            self.positions.removeAll()
            self.saveToFileUnsafe()
            self.manager.startUpdatingLocation()
        }
    }

    func stop() {
        manager.stopUpdatingLocation()
        flushToFile()
    }

    func getAndClearPositions() -> [[String: Any]] {
        var result: [[String: Any]] = []
        queue.sync {
            result = positions
            positions.removeAll()
        }
        flushToFile()
        return result
    }

    // [TRACK-030] Returns positions from the persisted file WITHOUT clearing
    // the in-memory buffer. Called before start() during crash recovery so
    // that positions that survived the kill are loaded into the Dart engine
    // before the native service clears them on start().
    func getRecoveryPositions() -> [[String: Any]] {
        var result: [[String: Any]] = []
        queue.sync {
            result = positions
            if let filePositions = loadFromFileUnsafe() {
                result.append(contentsOf: filePositions)
            }
        }
        return result
    }

    // [TRACK-030] Combined stop + drain + clear — atomic single-call round-trip
    func stopAndGetPositions() -> [[String: Any]] {
        var result: [[String: Any]] = []
        manager.stopUpdatingLocation()
        queue.sync {
            result = positions
            positions.removeAll()
        }
        saveToFileUnsafe()
        return result
    }

    func flushToFile() {
        queue.async { [weak self] in
            guard let self = self else { return }
            self.saveToFileUnsafe()
        }
    }

    // ── CLLocationManagerDelegate ──────────────────────────────

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        queue.async { [weak self] in
            guard let self = self else { return }
            if let latest = locations.last {
                self.lastLocation = latest
            }
            for loc in locations {
                self.positions.append([
                    "lat": loc.coordinate.latitude,
                    "lng": loc.coordinate.longitude,
                    "speed": loc.speed >= 0 ? loc.speed : 0,
                    "accuracy": loc.horizontalAccuracy,
                    "altitude": loc.altitude,
                    "timestamp": loc.timestamp.timeIntervalSince1970 * 1000,
                ])
            }
            // [TRACK-030] Flush on every batch — every position is persisted
            // to disk immediately so a kill at any point loses at most one
            // batch of locations (typically 1-5 points).
            self.saveToFileUnsafe()
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("[LocationService] CLLocationManager error: \(error.localizedDescription)")
    }

    // ── Persistence ────────────────────────────────────────────

    private func saveToFileUnsafe() {
        do {
            let data = try JSONSerialization.data(withJSONObject: positions)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("[LocationService] Failed to save: \(error)")
        }
    }

    // [TRACK-030] Loads positions from the persistence file without modifying
    // the in-memory buffer. Used during crash recovery.
    private func loadFromFileUnsafe() -> [[String: Any]]? {
        do {
            let data = try Data(contentsOf: fileURL)
            return try JSONSerialization.jsonObject(with: data) as? [[String: Any]]
        } catch {
            return nil
        }
    }
}
