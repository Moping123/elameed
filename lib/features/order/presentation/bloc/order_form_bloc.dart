import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/api_exception.dart';
import '../../data/repositories/order_repository.dart';

part 'order_form_event.dart';
part 'order_form_state.dart';

class OrderFormBloc extends Bloc<OrderFormEvent, OrderFormState> {
  OrderFormBloc(this._repository, {required this.courseId, required this.groupId})
      : super(const OrderFormState()) {
    on<OrderNameChanged>((e, emit) => emit(state.copyWith(name: e.value)));
    on<OrderPhoneChanged>((e, emit) => emit(state.copyWith(phone: e.value)));
    on<OrderResidenceChanged>(
        (e, emit) => emit(state.copyWith(residence: e.value)));
    on<OrderSubmitted>(_onSubmitted);
  }

  final OrderRepository _repository;
  final int courseId;
  final int groupId;

  Future<void> _onSubmitted(
    OrderSubmitted event,
    Emitter<OrderFormState> emit,
  ) async {
    if (!state.isValid) {
      emit(state.copyWith(showErrors: true));
      return;
    }

    emit(state.copyWith(status: OrderFormStatus.submitting));
    try {
      await _repository.createOrder(
        studentName: state.name.trim(),
        studentPhone: state.phone.trim(),
        residence: state.residence.trim(),
        courseId: courseId,
        groupId: groupId,
      );
      emit(state.copyWith(status: OrderFormStatus.success));
    } on ApiException catch (e) {
      emit(state.copyWith(status: OrderFormStatus.failure, errorMessage: e.message));
    } catch (_) {
      emit(state.copyWith(
        status: OrderFormStatus.failure,
        errorMessage: 'تعذر إرسال الطلب، تحقق من الاتصال بالإنترنت',
      ));
    }
  }
}
