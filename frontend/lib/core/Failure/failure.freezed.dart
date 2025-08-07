// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MainFailure {
  String get msg => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String msg) clientFailure,
    required TResult Function(String msg) serverFailure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String msg)? clientFailure,
    TResult? Function(String msg)? serverFailure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String msg)? clientFailure,
    TResult Function(String msg)? serverFailure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ClientMainFailure value) clientFailure,
    required TResult Function(_ServerMainFailure value) serverFailure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ClientMainFailure value)? clientFailure,
    TResult? Function(_ServerMainFailure value)? serverFailure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ClientMainFailure value)? clientFailure,
    TResult Function(_ServerMainFailure value)? serverFailure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MainFailureCopyWith<MainFailure> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MainFailureCopyWith<$Res> {
  factory $MainFailureCopyWith(
    MainFailure value,
    $Res Function(MainFailure) then,
  ) = _$MainFailureCopyWithImpl<$Res, MainFailure>;
  @useResult
  $Res call({String msg});
}

/// @nodoc
class _$MainFailureCopyWithImpl<$Res, $Val extends MainFailure>
    implements $MainFailureCopyWith<$Res> {
  _$MainFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? msg = null}) {
    return _then(
      _value.copyWith(
            msg: null == msg
                ? _value.msg
                : msg // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClientMainFailureImplCopyWith<$Res>
    implements $MainFailureCopyWith<$Res> {
  factory _$$ClientMainFailureImplCopyWith(
    _$ClientMainFailureImpl value,
    $Res Function(_$ClientMainFailureImpl) then,
  ) = __$$ClientMainFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String msg});
}

/// @nodoc
class __$$ClientMainFailureImplCopyWithImpl<$Res>
    extends _$MainFailureCopyWithImpl<$Res, _$ClientMainFailureImpl>
    implements _$$ClientMainFailureImplCopyWith<$Res> {
  __$$ClientMainFailureImplCopyWithImpl(
    _$ClientMainFailureImpl _value,
    $Res Function(_$ClientMainFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? msg = null}) {
    return _then(
      _$ClientMainFailureImpl(
        msg: null == msg
            ? _value.msg
            : msg // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ClientMainFailureImpl implements _ClientMainFailure {
  const _$ClientMainFailureImpl({required this.msg});

  @override
  final String msg;

  @override
  String toString() {
    return 'MainFailure.clientFailure(msg: $msg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClientMainFailureImpl &&
            (identical(other.msg, msg) || other.msg == msg));
  }

  @override
  int get hashCode => Object.hash(runtimeType, msg);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClientMainFailureImplCopyWith<_$ClientMainFailureImpl> get copyWith =>
      __$$ClientMainFailureImplCopyWithImpl<_$ClientMainFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String msg) clientFailure,
    required TResult Function(String msg) serverFailure,
  }) {
    return clientFailure(msg);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String msg)? clientFailure,
    TResult? Function(String msg)? serverFailure,
  }) {
    return clientFailure?.call(msg);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String msg)? clientFailure,
    TResult Function(String msg)? serverFailure,
    required TResult orElse(),
  }) {
    if (clientFailure != null) {
      return clientFailure(msg);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ClientMainFailure value) clientFailure,
    required TResult Function(_ServerMainFailure value) serverFailure,
  }) {
    return clientFailure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ClientMainFailure value)? clientFailure,
    TResult? Function(_ServerMainFailure value)? serverFailure,
  }) {
    return clientFailure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ClientMainFailure value)? clientFailure,
    TResult Function(_ServerMainFailure value)? serverFailure,
    required TResult orElse(),
  }) {
    if (clientFailure != null) {
      return clientFailure(this);
    }
    return orElse();
  }
}

abstract class _ClientMainFailure implements MainFailure {
  const factory _ClientMainFailure({required final String msg}) =
      _$ClientMainFailureImpl;

  @override
  String get msg;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClientMainFailureImplCopyWith<_$ClientMainFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerMainFailureImplCopyWith<$Res>
    implements $MainFailureCopyWith<$Res> {
  factory _$$ServerMainFailureImplCopyWith(
    _$ServerMainFailureImpl value,
    $Res Function(_$ServerMainFailureImpl) then,
  ) = __$$ServerMainFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String msg});
}

/// @nodoc
class __$$ServerMainFailureImplCopyWithImpl<$Res>
    extends _$MainFailureCopyWithImpl<$Res, _$ServerMainFailureImpl>
    implements _$$ServerMainFailureImplCopyWith<$Res> {
  __$$ServerMainFailureImplCopyWithImpl(
    _$ServerMainFailureImpl _value,
    $Res Function(_$ServerMainFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? msg = null}) {
    return _then(
      _$ServerMainFailureImpl(
        msg: null == msg
            ? _value.msg
            : msg // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ServerMainFailureImpl implements _ServerMainFailure {
  const _$ServerMainFailureImpl({required this.msg});

  @override
  final String msg;

  @override
  String toString() {
    return 'MainFailure.serverFailure(msg: $msg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerMainFailureImpl &&
            (identical(other.msg, msg) || other.msg == msg));
  }

  @override
  int get hashCode => Object.hash(runtimeType, msg);

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerMainFailureImplCopyWith<_$ServerMainFailureImpl> get copyWith =>
      __$$ServerMainFailureImplCopyWithImpl<_$ServerMainFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String msg) clientFailure,
    required TResult Function(String msg) serverFailure,
  }) {
    return serverFailure(msg);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String msg)? clientFailure,
    TResult? Function(String msg)? serverFailure,
  }) {
    return serverFailure?.call(msg);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String msg)? clientFailure,
    TResult Function(String msg)? serverFailure,
    required TResult orElse(),
  }) {
    if (serverFailure != null) {
      return serverFailure(msg);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ClientMainFailure value) clientFailure,
    required TResult Function(_ServerMainFailure value) serverFailure,
  }) {
    return serverFailure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ClientMainFailure value)? clientFailure,
    TResult? Function(_ServerMainFailure value)? serverFailure,
  }) {
    return serverFailure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ClientMainFailure value)? clientFailure,
    TResult Function(_ServerMainFailure value)? serverFailure,
    required TResult orElse(),
  }) {
    if (serverFailure != null) {
      return serverFailure(this);
    }
    return orElse();
  }
}

abstract class _ServerMainFailure implements MainFailure {
  const factory _ServerMainFailure({required final String msg}) =
      _$ServerMainFailureImpl;

  @override
  String get msg;

  /// Create a copy of MainFailure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerMainFailureImplCopyWith<_$ServerMainFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
