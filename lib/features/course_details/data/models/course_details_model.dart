import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../../core/utils/num_formatter.dart';
import 'course_contact_model.dart';
import 'course_group_model.dart';

class CourseDetailsModel extends Equatable {
  const CourseDetailsModel({
    required this.id,
    required this.title,
    required this.price,
    required this.groups,
    required this.contacts,
    this.description,
    this.shortDesc,
    this.imageUrl,
    this.currency = 'SDG',
    this.durationText,
  });

  final int id;
  final String title;
  final String? description;
  final String? shortDesc;
  final String? imageUrl;
  final double price;
  final String currency;
  final String? durationText;
  final List<CourseGroupModel> groups;
  final List<CourseContactModel> contacts;

  String get priceLabel =>
      '${price.withThousands} ${currency == 'SDG' ? 'ج.س' : currency}';

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      id: int.parse('${json['id']}'),
      title: json['title'] as String,
      description: json['description'] as String?,
      shortDesc: json['short_desc'] as String?,
      imageUrl: json['image_url'] as String?,
      price: double.parse('${json['price']}'),
      currency: (json['currency'] as String?) ?? 'SDG',
      durationText: json['duration_text'] as String?,
      groups: _decodeList(json['groups'] ?? json['groups_json'])
          .map(CourseGroupModel.fromJson)
          .toList(),
      contacts: _decodeList(json['contacts'] ?? json['contacts_json'])
          .map(CourseContactModel.fromJson)
          .toList(),
    );
  }

  /// الباك اند يرجع groups/contacts إما كمصفوفة مباشرة، أو كنص JSON
  /// (عمود view مبني بـ JSON_ARRAYAGG)، فنتعامل مع الحالتين هنا.
  static List<Map<String, dynamic>> _decodeList(dynamic raw) {
    if (raw == null) return const [];
    final decoded = raw is String ? jsonDecode(raw) : raw;
    return (decoded as List? ?? []).cast<Map<String, dynamic>>();
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        shortDesc,
        imageUrl,
        price,
        currency,
        durationText,
        groups,
        contacts,
      ];
}
