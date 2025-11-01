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
import CoreMedia
import UIKit
import YOLO

/// Manager for external display communication
class ExternalDisplayManager {
  static let shared = ExternalDisplayManager()

  private init() {}

  /// Posts YOLO results for external display
  func shareResults(_ results: YOLOResult) {
    NotificationCenter.default.post(
      name: .yoloResultsAvailable,
      object: nil,
      userInfo: ["results": results]
    )
  }

  /// Posts model change notification with task type and model name
  func notifyModelChange(task: YOLOTask, modelName: String) {
    let taskString = String(describing: task).lowercased()

    NotificationCenter.default.post(
      name: .modelDidChange,
      object: nil,
      userInfo: [
        "task": taskString,
        "modelName": modelName,
      ]
    )
  }
}
