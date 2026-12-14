import 'package:equatable/equatable.dart';

enum ContactType { call, whatsapp }

class CourseContactModel extends Equatable {
  const CourseContactModel({
    required this.id,
    required this.phone,
    required this.type,
    this.label,
  });

  final int id;
  final String? label;
  final String phone;
  final ContactType type;

  factory CourseContactModel.fromJson(Map<String, dynamic> json) =>
      CourseContactModel(
        id: int.parse('${json['id']}'),
        label: json['label'] as String?,
        phone: json['phone'] as String,
        type: json['type'] == 'whatsapp' ? ContactType.whatsapp : ContactType.call,
      );

  @override
  List<Object?> get props => [id, label, phone, type];
}
