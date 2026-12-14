import 'package:equatable/equatable.dart';

import '../../../../core/utils/num_formatter.dart';

class CourseModel extends Equatable {
  const CourseModel({
    required this.id,
    required this.title,
    required this.price,
    this.shortDesc,
    this.imageUrl,
    this.currency = 'SDG',
    this.durationText,
  });

  final int id;
  final String title;
  final String? shortDesc;
  final String? imageUrl;
  final double price;
  final String currency;
  final String? durationText;

  String get priceLabel => '${price.withThousands} ${_currencyLabel(currency)}';

  static String _currencyLabel(String code) => code == 'SDG' ? 'ج.س' : code;

  factory CourseModel.fromJson(Map<String, dynamic> json) => CourseModel(
        id: int.parse('${json['id']}'),
        title: json['title'] as String,
        shortDesc: json['short_desc'] as String?,
        imageUrl: json['image_url'] as String?,
        price: double.parse('${json['price']}'),
        currency: (json['currency'] as String?) ?? 'SDG',
        durationText: json['duration_text'] as String?,
      );

  @override
  List<Object?> get props =>
      [id, title, shortDesc, imageUrl, price, currency, durationText];
}
