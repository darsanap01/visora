import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/models/ar_hittest_result.dart';
import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:vector_math/vector_math_64.dart';

class ARViewer extends StatefulWidget {
  final String modelUrl;
  const ARViewer({super.key, required this.modelUrl});

  @override
  State<ARViewer> createState() => _ARViewerState();
}

class _ARViewerState extends State<ARViewer> {
  late ARSessionManager arSessionManager;
  late ARObjectManager arObjectManager;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AR Viewer')),
      body: ARView(
        onARViewCreated: _onARViewCreated,
      ),
    );
  }

  Future<void> _onARViewCreated(
    ARSessionManager sessionManager,
    ARObjectManager objectManager,
    ARAnchorManager anchorManager,
    ARLocationManager locationManager,
  ) async {
    arSessionManager = sessionManager;
    arObjectManager = objectManager;

    await arSessionManager.onInitialize(
      showFeaturePoints: false,
      showPlanes: true,
      handleTaps: true,
    );
    await arObjectManager.onInitialize();

    arSessionManager.onPlaneOrPointTap =
        (List<ARHitTestResult> hitTestResults) async {
      if (hitTestResults.isEmpty) return;
      final hit = hitTestResults.first;

      Vector3 position = Vector3.zero();
      Quaternion quaternionRotation = Quaternion.identity();
      Vector3 scale = Vector3.zero();

      hit.worldTransform.decompose(position, quaternionRotation, scale);

      final rotationVector = Vector4(
        quaternionRotation.x,
        quaternionRotation.y,
        quaternionRotation.z,
        quaternionRotation.w,
      );

      final node = ARNode(
        type: NodeType.webGLB,
        uri: widget.modelUrl,
        scale: Vector3(0.5, 0.5, 0.5),
        position: position,
        rotation: rotationVector, 
      );

      await arObjectManager.addNode(node);
    };
  }

  @override
  void dispose() {
    arSessionManager.dispose();
    super.dispose();
  }
}
