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
//  The RemoteModels file defines a registry of downloadable YOLO models available for each task type.
//  It provides a structured mapping between task categories (detection, segmentation, classification, etc.)
//  and the available models with their remote download URLs. These models are presented to users in the
//  application interface, allowing them to download and use additional models beyond those bundled with
//  the application. The dictionary structure enables easy filtering of models by task type and provides
//  all necessary information for the ModelDownloadManager to retrieve and install the models.

import Foundation

/// A dictionary mapping task names to available remote models with their download URLs.
public let remoteModelsInfo: [String: [(modelName: String, downloadURL: URL)]] = {
  let base = "https://github.com/ultralytics/yolo-ios-app/releases/download/v8.3.0"
  let sizes = ["n", "s", "m", "l", "x"]
  let tasks = [
    ("Detect", ""), ("Segment", "-seg"), ("Classify", "-cls"), ("Pose", "-pose"), ("OBB", "-obb"),
  ]
  return tasks.reduce(into: [:]) { result, task in
    result[task.0] = sizes.map { size in
      let model = "yolo11\(size)\(task.1)"
      return (model, URL(string: "\(base)/\(model).mlpackage.zip")!)
    }
  }
}()
