import 'package:hive/hive.dart';

part 'lead_model.g.dart';

@HiveType(typeId: 0)
class LeadModel extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String mobile;

  @HiveField(3)
  final String createdAt;

  @HiveField(4)
  final String status;

  LeadModel({
    required this.name,
    required this.email,
    required this.mobile,
    required this.createdAt,
    required this.status,
  });

  factory LeadModel.fromJson(Map<String, dynamic> json) {
    return LeadModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      createdAt: json['created_at'] ?? '',
      status: json['status'] ?? '',
    );
  }
}