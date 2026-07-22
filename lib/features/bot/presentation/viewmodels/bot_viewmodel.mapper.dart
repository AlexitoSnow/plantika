// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'bot_viewmodel.dart';

class BotViewModelMapper extends ClassMapperBase<BotViewModel> {
  BotViewModelMapper._();

  static BotViewModelMapper? _instance;
  static BotViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = BotViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'BotViewModel';

  static bool _$isLoading(BotViewModel v) => v.isLoading;
  static const Field<BotViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<BotViewModel> fields = const {#isLoading: _f$isLoading};

  static BotViewModel _instantiate(DecodingData data) {
    return BotViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static BotViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<BotViewModel>(map);
  }

  static BotViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<BotViewModel>(json);
  }
}

mixin BotViewModelMappable {
  String toJson() {
    return BotViewModelMapper.ensureInitialized().encodeJson<BotViewModel>(
      this as BotViewModel,
    );
  }

  Map<String, dynamic> toMap() {
    return BotViewModelMapper.ensureInitialized().encodeMap<BotViewModel>(
      this as BotViewModel,
    );
  }

  BotViewModelCopyWith<BotViewModel, BotViewModel, BotViewModel> get copyWith =>
      _BotViewModelCopyWithImpl<BotViewModel, BotViewModel>(
        this as BotViewModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return BotViewModelMapper.ensureInitialized().stringifyValue(
      this as BotViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return BotViewModelMapper.ensureInitialized().equalsValue(
      this as BotViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return BotViewModelMapper.ensureInitialized().hashValue(
      this as BotViewModel,
    );
  }
}

extension BotViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, BotViewModel, $Out> {
  BotViewModelCopyWith<$R, BotViewModel, $Out> get $asBotViewModel =>
      $base.as((v, t, t2) => _BotViewModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class BotViewModelCopyWith<$R, $In extends BotViewModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  BotViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _BotViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, BotViewModel, $Out>
    implements BotViewModelCopyWith<$R, BotViewModel, $Out> {
  _BotViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<BotViewModel> $mapper =
      BotViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  BotViewModel $make(CopyWithData data) =>
      BotViewModel(isLoading: data.get(#isLoading, or: $value.isLoading));

  @override
  BotViewModelCopyWith<$R2, BotViewModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _BotViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

