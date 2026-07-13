import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

class MlAnalysisResult {
  final int faceCount;
  final List<String> labels;
  final String? caption;

  const MlAnalysisResult({
    this.faceCount = 0,
    this.labels = const [],
    this.caption,
  });
}

class MlService {
  late FaceDetector _faceDetector;
  late ImageLabeler _labeler;
  bool _initialized = false;

  MlService() {
    _init();
  }

  void _init() {
    if (kIsWeb) return;
    try {
      _faceDetector = FaceDetector(
        options: FaceDetectorOptions(
          enableClassification: true,
          enableLandmarks: false,
          enableContours: false,
          performanceMode: FaceDetectorMode.fast,
        ),
      );
      _labeler = ImageLabeler(
        options: ImageLabelerOptions(confidenceThreshold: 0.6),
      );
      _initialized = true;
    } catch (_) {}
  }

  Future<MlAnalysisResult> analyzeImage(String imagePath) async {
    if (kIsWeb || !_initialized) {
      return const MlAnalysisResult();
    }

    try {
      final file = File(imagePath);
      if (!file.existsSync()) return const MlAnalysisResult();

      final inputImage = InputImage.fromFile(file);

      final faceResults = await _faceDetector.processImage(inputImage);
      final labelResults = await _labeler.processImage(inputImage);

      final labels = labelResults.map((l) => l.label).toList();
      final faceCount = faceResults.length;

      String? caption;
      if (labels.isNotEmpty || faceCount > 0) {
        final parts = <String>[];
        if (labels.isNotEmpty) {
          parts.add('A photo with ${labels.take(3).join(", ")}');
        }
        if (faceCount > 0) {
          parts.add(faceCount > 1 ? "featuring $faceCount people" : "featuring 1 person");
        }
        caption = parts.join(" ") + ".";
      }

      return MlAnalysisResult(faceCount: faceCount, labels: labels, caption: caption);
    } catch (_) {
      return const MlAnalysisResult();
    }
  }

  void dispose() {
    if (!_initialized) return;
    try { _faceDetector.close(); } catch (_) {}
    try { _labeler.close(); } catch (_) {}
  }
}
