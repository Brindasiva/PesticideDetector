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
//  The ThresholdProvider class enables fine-tuning of detection sensitivity and precision by modifying the
//  IoU and confidence thresholds, which are crucial for balancing the detection accuracy and the number of false positives.

import CoreML

/// Provides custom IoU and confidence thresholds for adjusting model predictions.
public class ThresholdProvider: MLFeatureProvider {
  /// Stores IoU and confidence thresholds as MLFeatureValue objects.
  var values: [String: MLFeatureValue]

  /// The set of feature names provided by this provider.
  public var featureNames: Set<String> {
    return Set(values.keys)
  }

  /// Initializes the provider with specified IoU and confidence thresholds.
  /// - Parameters:
  ///   - iouThreshold: The IoU threshold for determining object overlap.
  ///   - confidenceThreshold: The minimum confidence for considering a detection valid.
  init(iouThreshold: Double = 0.45, confidenceThreshold: Double = 0.25) {
    values = [
      "iouThreshold": MLFeatureValue(double: iouThreshold),
      "confidenceThreshold": MLFeatureValue(double: confidenceThreshold),
    ]
  }

  /// Returns the feature value for the given feature name.
  /// - Parameter featureName: The name of the feature.
  /// - Returns: The MLFeatureValue object corresponding to the feature name.
  public func featureValue(for featureName: String) -> MLFeatureValue? {
    return values[featureName]
  }
}
