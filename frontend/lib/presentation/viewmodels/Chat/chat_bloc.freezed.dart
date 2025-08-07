// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ChatEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatEventCopyWith<$Res> {
  factory $ChatEventCopyWith(ChatEvent value, $Res Function(ChatEvent) then) =
      _$ChatEventCopyWithImpl<$Res, ChatEvent>;
}

/// @nodoc
class _$ChatEventCopyWithImpl<$Res, $Val extends ChatEvent>
    implements $ChatEventCopyWith<$Res> {
  _$ChatEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetUsersImplCopyWith<$Res> {
  factory _$$GetUsersImplCopyWith(
    _$GetUsersImpl value,
    $Res Function(_$GetUsersImpl) then,
  ) = __$$GetUsersImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetUsersImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$GetUsersImpl>
    implements _$$GetUsersImplCopyWith<$Res> {
  __$$GetUsersImplCopyWithImpl(
    _$GetUsersImpl _value,
    $Res Function(_$GetUsersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetUsersImpl with DiagnosticableTreeMixin implements _GetUsers {
  const _$GetUsersImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatEvent.getUsers()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'ChatEvent.getUsers'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetUsersImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) {
    return getUsers();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) {
    return getUsers?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) {
    if (getUsers != null) {
      return getUsers();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) {
    return getUsers(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) {
    return getUsers?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) {
    if (getUsers != null) {
      return getUsers(this);
    }
    return orElse();
  }
}

abstract class _GetUsers implements ChatEvent {
  const factory _GetUsers() = _$GetUsersImpl;
}

/// @nodoc
abstract class _$$GetChatsImplCopyWith<$Res> {
  factory _$$GetChatsImplCopyWith(
    _$GetChatsImpl value,
    $Res Function(_$GetChatsImpl) then,
  ) = __$$GetChatsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String userID});
}

/// @nodoc
class __$$GetChatsImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$GetChatsImpl>
    implements _$$GetChatsImplCopyWith<$Res> {
  __$$GetChatsImplCopyWithImpl(
    _$GetChatsImpl _value,
    $Res Function(_$GetChatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userID = null}) {
    return _then(
      _$GetChatsImpl(
        userID: null == userID
            ? _value.userID
            : userID // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$GetChatsImpl with DiagnosticableTreeMixin implements _GetChats {
  const _$GetChatsImpl({required this.userID});

  @override
  final String userID;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatEvent.getChats(userID: $userID)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ChatEvent.getChats'))
      ..add(DiagnosticsProperty('userID', userID));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetChatsImpl &&
            (identical(other.userID, userID) || other.userID == userID));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userID);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetChatsImplCopyWith<_$GetChatsImpl> get copyWith =>
      __$$GetChatsImplCopyWithImpl<_$GetChatsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) {
    return getChats(userID);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) {
    return getChats?.call(userID);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) {
    if (getChats != null) {
      return getChats(userID);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) {
    return getChats(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) {
    return getChats?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) {
    if (getChats != null) {
      return getChats(this);
    }
    return orElse();
  }
}

abstract class _GetChats implements ChatEvent {
  const factory _GetChats({required final String userID}) = _$GetChatsImpl;

  String get userID;

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetChatsImplCopyWith<_$GetChatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendMessegeImplCopyWith<$Res> {
  factory _$$SendMessegeImplCopyWith(
    _$SendMessegeImpl value,
    $Res Function(_$SendMessegeImpl) then,
  ) = __$$SendMessegeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String senderId, String messege});
}

/// @nodoc
class __$$SendMessegeImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$SendMessegeImpl>
    implements _$$SendMessegeImplCopyWith<$Res> {
  __$$SendMessegeImplCopyWithImpl(
    _$SendMessegeImpl _value,
    $Res Function(_$SendMessegeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? senderId = null, Object? messege = null}) {
    return _then(
      _$SendMessegeImpl(
        senderId: null == senderId
            ? _value.senderId
            : senderId // ignore: cast_nullable_to_non_nullable
                  as String,
        messege: null == messege
            ? _value.messege
            : messege // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$SendMessegeImpl with DiagnosticableTreeMixin implements _SendMessege {
  const _$SendMessegeImpl({required this.senderId, required this.messege});

  @override
  final String senderId;
  @override
  final String messege;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatEvent.sendMessege(senderId: $senderId, messege: $messege)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ChatEvent.sendMessege'))
      ..add(DiagnosticsProperty('senderId', senderId))
      ..add(DiagnosticsProperty('messege', messege));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendMessegeImpl &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.messege, messege) || other.messege == messege));
  }

  @override
  int get hashCode => Object.hash(runtimeType, senderId, messege);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendMessegeImplCopyWith<_$SendMessegeImpl> get copyWith =>
      __$$SendMessegeImplCopyWithImpl<_$SendMessegeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) {
    return sendMessege(senderId, messege);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) {
    return sendMessege?.call(senderId, messege);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) {
    if (sendMessege != null) {
      return sendMessege(senderId, messege);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) {
    return sendMessege(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) {
    return sendMessege?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) {
    if (sendMessege != null) {
      return sendMessege(this);
    }
    return orElse();
  }
}

abstract class _SendMessege implements ChatEvent {
  const factory _SendMessege({
    required final String senderId,
    required final String messege,
  }) = _$SendMessegeImpl;

  String get senderId;
  String get messege;

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendMessegeImplCopyWith<_$SendMessegeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReceiveMessageEventImplCopyWith<$Res> {
  factory _$$ReceiveMessageEventImplCopyWith(
    _$ReceiveMessageEventImpl value,
    $Res Function(_$ReceiveMessageEventImpl) then,
  ) = __$$ReceiveMessageEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({dynamic msg});
}

/// @nodoc
class __$$ReceiveMessageEventImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$ReceiveMessageEventImpl>
    implements _$$ReceiveMessageEventImplCopyWith<$Res> {
  __$$ReceiveMessageEventImplCopyWithImpl(
    _$ReceiveMessageEventImpl _value,
    $Res Function(_$ReceiveMessageEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? msg = freezed}) {
    return _then(
      _$ReceiveMessageEventImpl(
        msg: freezed == msg
            ? _value.msg
            : msg // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc

class _$ReceiveMessageEventImpl
    with DiagnosticableTreeMixin
    implements _ReceiveMessageEvent {
  const _$ReceiveMessageEventImpl({required this.msg});

  @override
  final dynamic msg;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatEvent.receiveMessageEvent(msg: $msg)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ChatEvent.receiveMessageEvent'))
      ..add(DiagnosticsProperty('msg', msg));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiveMessageEventImpl &&
            const DeepCollectionEquality().equals(other.msg, msg));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(msg));

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiveMessageEventImplCopyWith<_$ReceiveMessageEventImpl> get copyWith =>
      __$$ReceiveMessageEventImplCopyWithImpl<_$ReceiveMessageEventImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) {
    return receiveMessageEvent(msg);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) {
    return receiveMessageEvent?.call(msg);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) {
    if (receiveMessageEvent != null) {
      return receiveMessageEvent(msg);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) {
    return receiveMessageEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) {
    return receiveMessageEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) {
    if (receiveMessageEvent != null) {
      return receiveMessageEvent(this);
    }
    return orElse();
  }
}

abstract class _ReceiveMessageEvent implements ChatEvent {
  const factory _ReceiveMessageEvent({required final dynamic msg}) =
      _$ReceiveMessageEventImpl;

  dynamic get msg;

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReceiveMessageEventImplCopyWith<_$ReceiveMessageEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConnectImplCopyWith<$Res> {
  factory _$$ConnectImplCopyWith(
    _$ConnectImpl value,
    $Res Function(_$ConnectImpl) then,
  ) = __$$ConnectImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectImplCopyWithImpl<$Res>
    extends _$ChatEventCopyWithImpl<$Res, _$ConnectImpl>
    implements _$$ConnectImplCopyWith<$Res> {
  __$$ConnectImplCopyWithImpl(
    _$ConnectImpl _value,
    $Res Function(_$ConnectImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ConnectImpl with DiagnosticableTreeMixin implements _Connect {
  const _$ConnectImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatEvent.connect()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'ChatEvent.connect'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ConnectImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUsers,
    required TResult Function(String userID) getChats,
    required TResult Function(String senderId, String messege) sendMessege,
    required TResult Function(dynamic msg) receiveMessageEvent,
    required TResult Function() connect,
  }) {
    return connect();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUsers,
    TResult? Function(String userID)? getChats,
    TResult? Function(String senderId, String messege)? sendMessege,
    TResult? Function(dynamic msg)? receiveMessageEvent,
    TResult? Function()? connect,
  }) {
    return connect?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUsers,
    TResult Function(String userID)? getChats,
    TResult Function(String senderId, String messege)? sendMessege,
    TResult Function(dynamic msg)? receiveMessageEvent,
    TResult Function()? connect,
    required TResult orElse(),
  }) {
    if (connect != null) {
      return connect();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUsers value) getUsers,
    required TResult Function(_GetChats value) getChats,
    required TResult Function(_SendMessege value) sendMessege,
    required TResult Function(_ReceiveMessageEvent value) receiveMessageEvent,
    required TResult Function(_Connect value) connect,
  }) {
    return connect(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUsers value)? getUsers,
    TResult? Function(_GetChats value)? getChats,
    TResult? Function(_SendMessege value)? sendMessege,
    TResult? Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult? Function(_Connect value)? connect,
  }) {
    return connect?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUsers value)? getUsers,
    TResult Function(_GetChats value)? getChats,
    TResult Function(_SendMessege value)? sendMessege,
    TResult Function(_ReceiveMessageEvent value)? receiveMessageEvent,
    TResult Function(_Connect value)? connect,
    required TResult orElse(),
  }) {
    if (connect != null) {
      return connect(this);
    }
    return orElse();
  }
}

abstract class _Connect implements ChatEvent {
  const factory _Connect() = _$ConnectImpl;
}

/// @nodoc
mixin _$ChatState {
  List<UserModel>? get users => throw _privateConstructorUsedError;
  List<MessageModel>? get message => throw _privateConstructorUsedError;
  bool? get loading => throw _privateConstructorUsedError;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatStateCopyWith<ChatState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatStateCopyWith<$Res> {
  factory $ChatStateCopyWith(ChatState value, $Res Function(ChatState) then) =
      _$ChatStateCopyWithImpl<$Res, ChatState>;
  @useResult
  $Res call({
    List<UserModel>? users,
    List<MessageModel>? message,
    bool? loading,
  });
}

/// @nodoc
class _$ChatStateCopyWithImpl<$Res, $Val extends ChatState>
    implements $ChatStateCopyWith<$Res> {
  _$ChatStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? users = freezed,
    Object? message = freezed,
    Object? loading = freezed,
  }) {
    return _then(
      _value.copyWith(
            users: freezed == users
                ? _value.users
                : users // ignore: cast_nullable_to_non_nullable
                      as List<UserModel>?,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as List<MessageModel>?,
            loading: freezed == loading
                ? _value.loading
                : loading // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChatStateImplCopyWith<$Res>
    implements $ChatStateCopyWith<$Res> {
  factory _$$ChatStateImplCopyWith(
    _$ChatStateImpl value,
    $Res Function(_$ChatStateImpl) then,
  ) = __$$ChatStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<UserModel>? users,
    List<MessageModel>? message,
    bool? loading,
  });
}

/// @nodoc
class __$$ChatStateImplCopyWithImpl<$Res>
    extends _$ChatStateCopyWithImpl<$Res, _$ChatStateImpl>
    implements _$$ChatStateImplCopyWith<$Res> {
  __$$ChatStateImplCopyWithImpl(
    _$ChatStateImpl _value,
    $Res Function(_$ChatStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? users = freezed,
    Object? message = freezed,
    Object? loading = freezed,
  }) {
    return _then(
      _$ChatStateImpl(
        users: freezed == users
            ? _value._users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<UserModel>?,
        message: freezed == message
            ? _value._message
            : message // ignore: cast_nullable_to_non_nullable
                  as List<MessageModel>?,
        loading: freezed == loading
            ? _value.loading
            : loading // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

class _$ChatStateImpl with DiagnosticableTreeMixin implements _ChatState {
  const _$ChatStateImpl({
    final List<UserModel>? users,
    final List<MessageModel>? message,
    this.loading,
  }) : _users = users,
       _message = message;

  final List<UserModel>? _users;
  @override
  List<UserModel>? get users {
    final value = _users;
    if (value == null) return null;
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<MessageModel>? _message;
  @override
  List<MessageModel>? get message {
    final value = _message;
    if (value == null) return null;
    if (_message is EqualUnmodifiableListView) return _message;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? loading;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ChatState(users: $users, message: $message, loading: $loading)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ChatState'))
      ..add(DiagnosticsProperty('users', users))
      ..add(DiagnosticsProperty('message', message))
      ..add(DiagnosticsProperty('loading', loading));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatStateImpl &&
            const DeepCollectionEquality().equals(other._users, _users) &&
            const DeepCollectionEquality().equals(other._message, _message) &&
            (identical(other.loading, loading) || other.loading == loading));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_users),
    const DeepCollectionEquality().hash(_message),
    loading,
  );

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatStateImplCopyWith<_$ChatStateImpl> get copyWith =>
      __$$ChatStateImplCopyWithImpl<_$ChatStateImpl>(this, _$identity);
}

abstract class _ChatState implements ChatState {
  const factory _ChatState({
    final List<UserModel>? users,
    final List<MessageModel>? message,
    final bool? loading,
  }) = _$ChatStateImpl;

  @override
  List<UserModel>? get users;
  @override
  List<MessageModel>? get message;
  @override
  bool? get loading;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatStateImplCopyWith<_$ChatStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
