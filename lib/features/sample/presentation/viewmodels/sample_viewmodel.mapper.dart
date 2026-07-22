// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'sample_viewmodel.dart';

class SampleViewModelMapper extends ClassMapperBase<SampleViewModel> {
  SampleViewModelMapper._();

  static SampleViewModelMapper? _instance;
  static SampleViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SampleViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'SampleViewModel';

  static bool _$isLoading(SampleViewModel v) => v.isLoading;
  static const Field<SampleViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<SampleViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static SampleViewModel _instantiate(DecodingData data) {
    return SampleViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static SampleViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SampleViewModel>(map);
  }

  static SampleViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<SampleViewModel>(json);
  }
}

mixin SampleViewModelMappable {
  String toJson() {
    return SampleViewModelMapper.ensureInitialized()
        .encodeJson<SampleViewModel>(this as SampleViewModel);
  }

  Map<String, dynamic> toMap() {
    return SampleViewModelMapper.ensureInitialized().encodeMap<SampleViewModel>(
      this as SampleViewModel,
    );
  }

  SampleViewModelCopyWith<SampleViewModel, SampleViewModel, SampleViewModel>
  get copyWith =>
      _SampleViewModelCopyWithImpl<SampleViewModel, SampleViewModel>(
        this as SampleViewModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return SampleViewModelMapper.ensureInitialized().stringifyValue(
      this as SampleViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return SampleViewModelMapper.ensureInitialized().equalsValue(
      this as SampleViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return SampleViewModelMapper.ensureInitialized().hashValue(
      this as SampleViewModel,
    );
  }
}

extension SampleViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, SampleViewModel, $Out> {
  SampleViewModelCopyWith<$R, SampleViewModel, $Out> get $asSampleViewModel =>
      $base.as((v, t, t2) => _SampleViewModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class SampleViewModelCopyWith<$R, $In extends SampleViewModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  SampleViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _SampleViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, SampleViewModel, $Out>
    implements SampleViewModelCopyWith<$R, SampleViewModel, $Out> {
  _SampleViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<SampleViewModel> $mapper =
      SampleViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  SampleViewModel $make(CopyWithData data) =>
      SampleViewModel(isLoading: data.get(#isLoading, or: $value.isLoading));

  @override
  SampleViewModelCopyWith<$R2, SampleViewModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _SampleViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

