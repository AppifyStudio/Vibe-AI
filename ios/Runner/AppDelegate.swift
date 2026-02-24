import Flutter
import UIKit
import Photos

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    let controller = window?.rootViewController as! FlutterViewController
    let channel = FlutterMethodChannel(
      name: "com.vibeai.gallery",
      binaryMessenger: controller.binaryMessenger
    )

    channel.setMethodCallHandler { [weak self] (call, result) in
      switch call.method {
      case "saveVideoToGallery":
        guard let args = call.arguments as? [String: Any],
              let path = args["path"] as? String else {
          result(["saved": false, "error": "path gerekli"])
          return
        }
        self?.saveVideo(path: path, result: result)
      case "openPhotosApp":
        if let url = URL(string: "photos-redirect://") {
          UIApplication.shared.open(url)
        }
        result(true)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func saveVideo(path: String, result: @escaping FlutterResult) {
    guard FileManager.default.fileExists(atPath: path) else {
      result(["saved": false, "error": "Dosya bulunamadı"])
      return
    }

    let fileURL = URL(fileURLWithPath: path)
    var placeholderID: String?

    PHPhotoLibrary.shared().performChanges({
      let request = PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: fileURL)
      request?.creationDate = Date()
      placeholderID = request?.placeholderForCreatedAsset?.localIdentifier
    }) { success, error in
      DispatchQueue.main.async {
        if success, let pid = placeholderID {
          // Kaydedilen asset'i bul ve detaylarını dön
          let assets = PHAsset.fetchAssets(withLocalIdentifiers: [pid], options: nil)
          if let asset = assets.firstObject {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
            let dateStr = formatter.string(from: asset.creationDate ?? Date())

            result([
              "saved": true,
              "assetId": asset.localIdentifier,
              "duration": asset.duration,
              "date": dateStr,
              "mediaType": asset.mediaType.rawValue, // 2 = video
              "width": asset.pixelWidth,
              "height": asset.pixelHeight,
              "error": ""
            ])
          } else {
            result(["saved": true, "error": "Asset oluştu ama bulunamadı"])
          }
        } else {
          result(["saved": false, "error": error?.localizedDescription ?? "Bilinmeyen hata"])
        }
      }
    }
  }
}
