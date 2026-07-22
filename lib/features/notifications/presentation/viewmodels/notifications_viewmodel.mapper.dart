// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'notifications_viewmodel.dart';

class NotificationsViewModelMapper
    extends ClassMapperBase<NotificationsViewModel> {
  NotificationsViewModelMapper._();

  static NotificationsViewModelMapper? _instance;
  static NotificationsViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = NotificationsViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'NotificationsViewModel';

  static bool _$isLoading(NotificationsViewModel v) => v.isLoading;
  static const Field<NotificationsViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<NotificationsViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static NotificationsViewModel _instantiate(DecodingData data) {
    return NotificationsViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static NotificationsViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<NotificationsViewModel>(map);
  }

  static NotificationsViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<NotificationsViewModel>(json);
  }
}

mixin NotificationsViewModelMappable {
  String toJson() {
    return NotificationsViewModelMapper.ensureInitialized()
        .encodeJson<NotificationsViewModel>(this as NotificationsViewModel);
  }

  Map<String, dynamic> toMap() {
    return NotificationsViewModelMapper.ensureInitialized()
        .encodeMap<NotificationsViewModel>(this as NotificationsViewModel);
  }

  NotificationsViewModelCopyWith<
    NotificationsViewModel,
    NotificationsViewModel,
    NotificationsViewModel
  >
  get copyWith =>
      _NotificationsViewModelCopyWithImpl<
        NotificationsViewModel,
        NotificationsViewModel
      >(this as NotificationsViewModel, $identity, $identity);
  @override
  String toString() {
    return NotificationsViewModelMapper.ensureInitialized().stringifyValue(
      this as NotificationsViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return NotificationsViewModelMapper.ensureInitialized().equalsValue(
      this as NotificationsViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return NotificationsViewModelMapper.ensureInitialized().hashValue(
      this as NotificationsViewModel,
    );
  }
}

extension NotificationsViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, NotificationsViewModel, $Out> {
  NotificationsViewModelCopyWith<$R, NotificationsViewModel, $Out>
  get $asNotificationsViewModel => $base.as(
    (v, t, t2) => _NotificationsViewModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class NotificationsViewModelCopyWith<
  $R,
  $In extends NotificationsViewModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  NotificationsViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _NotificationsViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, NotificationsViewModel, $Out>
    implements
        NotificationsViewModelCopyWith<$R, NotificationsViewModel, $Out> {
  _NotificationsViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<NotificationsViewModel> $mapper =
      NotificationsViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  NotificationsViewModel $make(CopyWithData data) => NotificationsViewModel(
    isLoading: data.get(#isLoading, or: $value.isLoading),
  );

  @override
  NotificationsViewModelCopyWith<$R2, NotificationsViewModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _NotificationsViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

