import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_ml_kit/google_ml_kit.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  CameraController? _controller;
  late List<CameraDescription> cameras;
  bool _initialized = false;
  String _extractedText = '';

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    cameras = await availableCameras();
    if (cameras.isEmpty) return;
    _controller = CameraController(cameras.first, ResolutionPreset.medium, enableAudio: false);
    await _controller!.initialize();
    setState(() => _initialized = true);
  }

  Future<void> _captureAndScan() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    final file = await _controller!.takePicture();
    final inputImage = InputImage.fromFilePath(file.path);
    final textRecognizer = GoogleMlKit.vision.textRecognizer();
    final result = await textRecognizer.processImage(inputImage);
    await textRecognizer.close();
    setState(() {
      _extractedText = result.text;
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Page (OCR)')),
      body: Column(
        children: [
          AspectRatio(aspectRatio: _controller!.value.aspectRatio, child: CameraPreview(_controller!)),
          ElevatedButton(onPressed: _captureAndScan, child: const Text('Capture & Extract Text')),
          Expanded(child: SingleChildScrollView(child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(_extractedText.isEmpty ? 'No text yet' : _extractedText),
          ))),
        ],
      ),
    );
  }
}
