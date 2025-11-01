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
//  The YOLOTask enum defines the different types of computer vision tasks that the YOLO models can perform.
//  Each task represents a distinct type of machine learning capability, from basic object detection to
//  more advanced tasks like instance segmentation, pose estimation, oriented bounding box detection,
//  and image classification. This enum is used throughout the application to configure the model loading
//  and inference pipeline for the specific task selected by the user.

import Foundation

/// Represents the different computer vision tasks supported by YOLO models.
///
/// This enumeration defines the various computer vision tasks that can be performed
/// by YOLO models, each requiring different model architectures and processing pipelines.
/// The task type determines how the model processes input images and what kind of
/// results it produces.
public enum YOLOTask {
  /// Standard object detection task that identifies and localizes objects with bounding boxes.
  ///
  /// Detection models produce rectangular bounding boxes around detected objects
  /// along with class labels and confidence scores.
  case detect

  /// Instance segmentation task that creates pixel-level masks for detected objects.
  ///
  /// Segmentation models produce precise object outlines (masks) for each detected object,
  /// providing more detailed boundaries than rectangular bounding boxes.
  case segment

  /// Human pose estimation task that identifies key points of human figures.
  ///
  /// Pose estimation models detect human figures and identify the positions of key body
  /// joints and points, useful for tracking human movements and poses.
  case pose

  /// Oriented bounding box detection for objects at various angles.
  ///
  /// OBB models detect objects with rotated bounding boxes, providing better fitting
  /// boundaries for objects that are not aligned with the image axes.
  case obb

  /// Image classification task that identifies the primary subject of an image.
  ///
  /// Classification models predict what an image contains without localizing objects,
  /// returning class labels and confidence scores for the entire image.
  case classify
}
