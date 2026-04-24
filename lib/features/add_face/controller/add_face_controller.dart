import 'dart:developer';
import 'dart:io';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_face_mesh_detection/google_mlkit_face_mesh_detection.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:pension_admin/features/dashboard/data/dashboard_controller.dart';

class AddFaceState {
  final CameraController? cameraController;
  final bool isInitialized;
  final bool isFrontCamera;
  final double progress;
  final String? capturedImagePath;
  final bool isFaceDetected;
  final bool isProperLight;
  final bool isUploading;

  AddFaceState({
    this.cameraController,
    this.isInitialized = false,
    this.isFrontCamera = true,
    this.capturedImagePath,
    this.progress = 0.0,
    this.isFaceDetected = false,
    this.isProperLight = true,
    this.isUploading = false,
  });

  AddFaceState copyWith({
    CameraController? cameraController,
    bool? isInitialized,
    bool? isFrontCamera,
    double? progress,
    String? capturedImagePath,
    bool? isFaceDetected,
    bool? isProperLight,
    bool? isUploading,
  }) {
    return AddFaceState(
      cameraController: cameraController ?? this.cameraController,
      isInitialized: isInitialized ?? this.isInitialized,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      progress: progress ?? this.progress,
      capturedImagePath: capturedImagePath ?? this.capturedImagePath,
      isFaceDetected: isFaceDetected ?? this.isFaceDetected,
      isProperLight: isProperLight ?? this.isProperLight,
      isUploading: isUploading ?? this.isUploading,
    );
  }
}

class AddFaceController extends AutoDisposeNotifier<AddFaceState> {
  List<CameraDescription> _cameras = [];
  final FaceMeshDetector _faceDetector = FaceMeshDetector(
    option: FaceMeshDetectorOptions.faceMesh,
  );
  bool _isProcessingFrame = false;

  @override
  AddFaceState build() {
    ref.onDispose(() {
      state.cameraController?.dispose();
      _faceDetector.close();
    });
    _initCamera();
    return AddFaceState();
  }

  Future<void> flipCamera() async {
    state = state.copyWith(isFrontCamera: !state.isFrontCamera);
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) return;

      final camera = state.isFrontCamera
          ? _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.front,
              orElse: () => _cameras.first,
            )
          : _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.back,
              orElse: () => _cameras.first,
            );

      final controller = CameraController(
        camera,
        ResolutionPreset.veryHigh,
        enableAudio: false,
        imageFormatGroup: defaultTargetPlatform == TargetPlatform.android
            ? ImageFormatGroup.nv21
            : ImageFormatGroup.bgra8888,
      );
      await controller.initialize();

      state = state.copyWith(cameraController: controller, isInitialized: true);

      controller.startImageStream((CameraImage image) {
        _processCameraImage(image, camera);
      });
    } catch (e) {
      debugPrint('Error initializing camera: $e');
    }
  }

  Future<void> _processCameraImage(
    CameraImage image,
    CameraDescription camera,
  ) async {
    if (_isProcessingFrame) return;
    _isProcessingFrame = true;

    try {
      // 1. Calculate brightness immediately before any MLKit operations
      double averageBrightness = 0;
      if (image.format.raw == 35 || image.format.raw == 17) {
        final yPlane = image.planes[0].bytes;
        int sum = 0;
        int step = 10;
        for (int i = 0; i < yPlane.length; i += step) {
          sum += yPlane[i];
        }
        averageBrightness = sum / (yPlane.length / step);
      } else {
        final bgraBytes = image.planes[0].bytes;
        int sum = 0;
        int step = 4 * 10;
        for (int i = 0; i < bgraBytes.length; i += step) {
          sum += (bgraBytes[i] + bgraBytes[i + 1] + bgraBytes[i + 2]) ~/ 3;
        }
        averageBrightness = sum / (bgraBytes.length / step);
      }

      // Threshold 90.0 is approx 35% of 255. Below 90 usually means a completely dark room or covered camera.
      final bool isProperLight = averageBrightness > 90.0;

      if (state.isProperLight != isProperLight) {
        state = state.copyWith(isProperLight: isProperLight);
      }

      // 2. Prepare MLKit Object
      final WriteBuffer allBytes = WriteBuffer();
      for (final Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }
      final bytes = allBytes.done().buffer.asUint8List();

      final Size imageSize = Size(
        image.width.toDouble(),
        image.height.toDouble(),
      );
      final inputImageRotation =
          InputImageRotationValue.fromRawValue(camera.sensorOrientation) ??
          InputImageRotation.rotation0deg;
      final inputImageFormat =
          InputImageFormatValue.fromRawValue(image.format.raw) ??
          (defaultTargetPlatform == TargetPlatform.android
              ? InputImageFormat.nv21
              : InputImageFormat.bgra8888);

      final inputImageData = InputImageMetadata(
        size: imageSize,
        rotation: inputImageRotation,
        format: inputImageFormat,
        bytesPerRow: image.planes[0].bytesPerRow,
      );

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: inputImageData,
      );
      final meshes = await _faceDetector.processImage(inputImage);

      final bool faceDetected = meshes.isNotEmpty;
      if (state.isFaceDetected != faceDetected) {
        state = state.copyWith(isFaceDetected: faceDetected);
      }
    } catch (e) {
      if (state.isFaceDetected) {
        state = state.copyWith(isFaceDetected: false);
      }
    } finally {
      await Future.delayed(const Duration(milliseconds: 150));
      _isProcessingFrame = false;
    }
  }

  Future<void> capturePhoto() async {
    if (state.cameraController != null &&
        state.cameraController!.value.isInitialized) {
      if (!state.isFaceDetected) return; // Prevent capture if no face

      try {
        await state.cameraController!.stopImageStream();

        try {
          // Force hardware lens to lock focus natively if supported (crucial for close-up portraits)
          await state.cameraController!.setFocusMode(FocusMode.auto);
        } catch (_) {}

        // Allow Android native camera buffers to cleanly flush out high-res ML frames before capturing picture
        await Future.delayed(const Duration(milliseconds: 700));

        final image = await state.cameraController!.takePicture();
        state = state.copyWith(capturedImagePath: image.path);

        // uploadFace(pensionId: "TEMP_ID", name: "TEMP_NAME");
      } catch (e) {
        debugPrint('Error taking picture: $e');
      }
    }
  }

  Future<void> retake() async {
    state = AddFaceState(
      cameraController: state.cameraController,
      isInitialized: state.isInitialized,
      isFrontCamera: state.isFrontCamera,
      progress: 0.0,
      capturedImagePath: null,
      isFaceDetected: false,
      isProperLight: state.isProperLight,
    );

    try {
      final camera = state.isFrontCamera
          ? _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.front,
              orElse: () => _cameras.first,
            )
          : _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.back,
              orElse: () => _cameras.first,
            );

      await state.cameraController?.startImageStream((CameraImage image) {
        _processCameraImage(image, camera);
      });
    } catch (e) {
      debugPrint("Camera start issue: $e");
    }
  }

  Future<String?> uploadFace({
    required String pensionId,
    required String name,
  }) async {
    if (state.capturedImagePath == null) return "No image captured";

    state = state.copyWith(isUploading: true);

    try {
      final dio = Dio();

      final formData = FormData.fromMap({
        "pension_id": pensionId,
        "name": name,
        "file": await MultipartFile.fromFile(
          state.capturedImagePath!,
          filename: state.capturedImagePath!.split('/').last,
        ),
      });

      log(formData.fields.toString());
      log("File exists: ${await File(state.capturedImagePath!).exists()}");

      final response = await dio.post(ApiEndpoints.register, data: formData);

      debugPrint('Upload success: ${response.data}');

      // Automatically refresh dashboard to show the new pensioner
      ref.invalidate(dashboardControllerProvider);

      return null;
    } catch (e) {
      debugPrint('Upload issue: $e');
      if (e is DioException) {
        final responseData = e.response?.data;
        if (responseData is Map && responseData['detail'] != null) {
          return responseData['detail'].toString();
        }
        return e.message ?? "Network error occurred";
      }
      return "System error: $e";
    } finally {
      state = state.copyWith(isUploading: false);
    }
  }
}

final addFaceControllerProvider =
    NotifierProvider.autoDispose<AddFaceController, AddFaceState>(
      () => AddFaceController(),
    );
