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

    // [TRACK-030] Flush pending positions on terminate
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(applicationWillTerminate),
      name: UIApplication.willTerminateNotification,
      object: nil
    )

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  @objc func applicationWillTerminate() {
    LocationService.shared.flushToFile()
  }
}

// ── Native Background Location Service ────────────────────────

class LocationService: NSObject, CLLocationManagerDelegate {
    static let shared = LocationService()

    private let manager = CLLocationManager()
    private let queue = DispatchQueue(label: "com.qallariy.juega.location")
    private var positions: [[String: Any]] = []
    private let fileURL: URL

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
