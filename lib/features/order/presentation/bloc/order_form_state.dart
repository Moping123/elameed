part of 'order_form_bloc.dart';

enum OrderFormStatus { editing, submitting, success, failure }

final class OrderFormState extends Equatable {
  const OrderFormState({
    this.status = OrderFormStatus.editing,
    this.name = '',
    this.phone = '',
    this.residence = '',
    this.showErrors = false,
    this.errorMessage,
  });

  final OrderFormStatus status;
  final String name;
  final String phone;
  final String residence;
  final bool showErrors;
  final String? errorMessage;

  bool get isSubmitting => status == OrderFormStatus.submitting;

  String? get nameError =>
      showErrors && name.trim().length < 3 ? 'الاسم قصير جداً' : null;

  String? get phoneError => showErrors && !_isValidPhone(phone)
      ? 'رقم الهاتف غير صحيح (مثال: 0912345678)'
      : null;

  String? get residenceError =>
      showErrors && residence.trim().isEmpty ? 'الرجاء إدخال السكن' : null;

  bool get isValid =>
      name.trim().length >= 3 && _isValidPhone(phone) && residence.trim().isNotEmpty;

  static bool _isValidPhone(String phone) =>
      RegExp(r'^(?:\+?249|0)?9\d{8}$').hasMatch(phone.trim());

  OrderFormState copyWith({
    OrderFormStatus? status,
    String? name,
    String? phone,
    String? residence,
    bool? showErrors,
    String? errorMessage,
  }) {
    return OrderFormState(
      status: status ?? this.status,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      residence: residence ?? this.residence,
      showErrors: showErrors ?? this.showErrors,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, name, phone, residence, showErrors, errorMessage];
}
