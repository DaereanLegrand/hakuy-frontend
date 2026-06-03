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

    if let controller = window?.rootViewController as? FlutterViewController {
      let channel = FlutterMethodChannel(
        name: "com.qallariy.juega/location",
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
        case "clear":
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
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
        var shouldFlush = false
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
            shouldFlush = self.positions.count % 10 == 0
            if shouldFlush {
                self.saveToFileUnsafe()
            }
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
}
