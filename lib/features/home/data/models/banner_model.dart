import 'package:equatable/equatable.dart';

class BannerModel extends Equatable {
  const BannerModel({
    required this.id,
    required this.title,
    this.subtitle,
    this.imageUrl,
    this.courseId,
  });

  final int id;
  final String title;
  final String? subtitle;
  final String? imageUrl;
  final int? courseId;

  /// PDO في PHP يرجع الأرقام كنصوص أحياناً، لذلك نستخدم parse.
  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        id: int.parse('${json['id']}'),
        title: json['title'] as String,
        subtitle: json['subtitle'] as String?,
        imageUrl: json['image_url'] as String?,
        courseId: json['course_id'] == null
            ? null
            : int.parse('${json['course_id']}'),
      );

  @override
  List<Object?> get props => [id, title, subtitle, imageUrl, courseId];
}
