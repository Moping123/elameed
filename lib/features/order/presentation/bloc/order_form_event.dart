part of 'order_form_bloc.dart';

sealed class OrderFormEvent extends Equatable {
  const OrderFormEvent();

  @override
  List<Object?> get props => [];
}

final class OrderNameChanged extends OrderFormEvent {
  const OrderNameChanged(this.value);
  final String value;

  @override
  List<Object?> get props => [value];
}

final class OrderPhoneChanged extends OrderFormEvent {
  const OrderPhoneChanged(this.value);
  final String value;

  @override
  List<Object?> get props => [value];
}

final class OrderResidenceChanged extends OrderFormEvent {
  const OrderResidenceChanged(this.value);
  final String value;

  @override
  List<Object?> get props => [value];
}

final class OrderSubmitted extends OrderFormEvent {
  const OrderSubmitted();
}
