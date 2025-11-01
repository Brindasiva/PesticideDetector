// Custom iOS Object Detection App 🚀
// Based on Ultralytics YOLO iOS Project
//
// Copyright (c) 2025 IdanTechSolutions,LLC
//
// This file is a modified version of software originally part of the
// Ultralytics YOLO Package, licensed under the GNU Affero General Public License v3.0.
// See https://www.gnu.org/licenses/agpl-3.0.html for license details.
//
// Original source: https://github.com/ultralytics/yolo-ios-app
// Ultralytics License Info: https://ultralytics.com/license
//
// Modifications include custom branding, UI updates, and integration of a
// proprietary Core ML model for object detection. This derivative work
// remains under the AGPL-3.0 license as required.
//
import Foundation

// Notification names for external display events
extension Notification.Name {
  static let externalDisplayConnected = Notification.Name("ExternalDisplayConnected")
  static let externalDisplayDisconnected = Notification.Name("ExternalDisplayDisconnected")
  static let externalDisplayReady = Notification.Name("ExternalDisplayReady")
  static let modelDidChange = Notification.Name("ModelDidChange")
  static let shareCameraSession = Notification.Name("ShareCameraSession")
  static let yoloResultsAvailable = Notification.Name("YOLOResultsAvailable")
  static let thresholdDidChange = Notification.Name("ThresholdDidChange")
  static let taskDidChange = Notification.Name("TaskDidChange")
  static let detectionCountDidUpdate = Notification.Name("DetectionCountDidUpdate")
}
