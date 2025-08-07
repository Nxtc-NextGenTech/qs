part of 'count_bloc.dart';

@freezed
class CountState with _$CountState {
  const factory CountState({required int count}) = _CountState;

  factory CountState.initial() => const CountState(count: 0);
}
