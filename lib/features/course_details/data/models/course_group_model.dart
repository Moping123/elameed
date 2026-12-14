import 'package:equatable/equatable.dart';

class CourseGroupModel extends Equatable {
  const CourseGroupModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    this.name,
    this.days,
  });

  final int id;
  final String? name;
  final String startTime; // "09:00:00" كما يرجعها MySQL TIME
  final String endTime;
  final String? days;

  /// "09:00" بدل "09:00:00"
  String get timeRangeLabel =>
      '${_shortTime(startTime)} - ${_shortTime(endTime)}';

  static String _shortTime(String time) =>
      time.length >= 5 ? time.substring(0, 5) : time;

  factory CourseGroupModel.fromJson(Map<String, dynamic> json) =>
      CourseGroupModel(
        id: int.parse('${json['id']}'),
        name: json['name'] as String?,
        startTime: json['start_time'] as String,
        endTime: json['end_time'] as String,
        days: json['days'] as String?,
      );

  @override
  List<Object?> get props => [id, name, startTime, endTime, days];
}
