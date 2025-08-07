import 'package:bloc_boilerplate/domain/services/count_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'count_event.dart';
part 'count_state.dart';
part 'count_bloc.freezed.dart';

@injectable
class CountBloc extends Bloc<CountEvent, CountState> {
  CountService service;
  CountBloc(this.service) : super(CountState.initial()) {
    on<_Increment>((event, emit) async {
      final newCount = await service.increment(count: state.count);
      emit(state.copyWith(count: newCount));
    });

    on<_Decrement>((event, emit) async {
      final newCount = await service.decrement(count: state.count);
      emit(state.copyWith(count: newCount));
    });
  }
}
