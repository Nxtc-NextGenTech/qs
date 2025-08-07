part of 'count_bloc.dart';

@freezed
class CountEvent with _$CountEvent {
  const factory CountEvent.increment() = _Increment;

  const factory CountEvent.decrement() = _Decrement;
}
