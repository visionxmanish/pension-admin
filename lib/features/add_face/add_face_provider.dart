import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/network/dio_client.dart';

class AddFaceState {
  final CameraController? cameraController;
  final bool isInitialized;
  final bool isFrontCamera;
  final double progress;
  final String? capturedImagePath;

  AddFaceState({
    this.cameraController,
    this.isInitialized = false,
    this.isFrontCamera = true,
    this.capturedImagePath,
    this.progress = 0.74,
  });

  AddFaceState copyWith({
    CameraController? cameraController,
    bool? isInitialized,
    bool? isFrontCamera,
    double? progress,
    String? capturedImagePath,
  }) {
    return AddFaceState(
      cameraController: cameraController ?? this.cameraController,
      isInitialized: isInitialized ?? this.isInitialized,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      progress: progress ?? this.progress,
      capturedImagePath: capturedImagePath ?? this.capturedImagePath,
    );
  }
}

class AddFaceNotifier extends AutoDisposeNotifier<AddFaceState> {
  List<CameraDescription> _cameras = [];

  @override
  AddFaceState build() {
    ref.onDispose(() {
      state.cameraController?.dispose();
    });
    _initCamera();
    return AddFaceState();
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
        ResolutionPreset.high,
        enableAudio: false,
      );

      await controller.initialize();

      state = state.copyWith(cameraController: controller, isInitialized: true);
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  Future<void> uploadFace() async {
    // localhost:8000/register
    // pension_id : String : required
    // name : String : required
    // file : File : required

    try {
      final dio = DioClient.instance;
      final response = await dio.post(
        "${ApiConstants.baseUrl}/register",
        data: {
          "pension_id": "123456789",
          "name": "Test Data",
          "file": File(state.capturedImagePath!),
        },
      );
      print(response);
    } catch (e) {
      print(e);
    }
  }

  Future<void> toggleCamera() async {
    final wasInitialized = state.isInitialized;
    if (wasInitialized) {
      await state.cameraController?.dispose();
    }
    state = state.copyWith(
      isInitialized: false,
      isFrontCamera: !state.isFrontCamera,
    );
    await _initCamera();
  }

  Future<void> capturePhoto() async {
    if (state.cameraController != null &&
        state.cameraController!.value.isInitialized) {
      try {
        final image = await state.cameraController!.takePicture();
        print('Captured photo: ${image.path}');
        state = state.copyWith(capturedImagePath: image.path);
        // Handle the captured image as needed

        uploadFace();
      } catch (e) {
        print('Error taking picture: $e');
      }
    }
  }

  void retake() {
    state = state.copyWith(progress: 0.0);
    // Add logic here to reset capture state if any
  }
}

final addFaceProvider =
    NotifierProvider.autoDispose<AddFaceNotifier, AddFaceState>(
      () => AddFaceNotifier(),
    );
