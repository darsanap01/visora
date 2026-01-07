import 'package:cloud_firestore/cloud_firestore.dart';


class Model3D {
  final String id;
  final String name;
  final String url;
  final String uploaderId;
  final bool approved;
  final DateTime? uploadedAt;

  Model3D({
    required this.id,
    required this.name,
    required this.url,
    required this.uploaderId,
    required this.approved,
    required this.uploadedAt,
  });

  factory Model3D.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Model3D(
      id: doc.id,
      name: data['name'] ?? '',
      url: data['url'] ?? '',
      uploaderId: data['uploaderId'] ?? '',
      approved: data['approved'] ?? false,
      uploadedAt: (data['uploadedAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
      'uploaderId': uploaderId,
      'approved': approved,
      'uploadedAt': uploadedAt != null
          ? Timestamp.fromDate(uploadedAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}
