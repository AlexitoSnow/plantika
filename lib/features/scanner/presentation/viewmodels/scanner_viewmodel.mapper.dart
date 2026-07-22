// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'scanner_viewmodel.dart';

class ScannerViewModelMapper extends ClassMapperBase<ScannerViewModel> {
  ScannerViewModelMapper._();

  static ScannerViewModelMapper? _instance;
  static ScannerViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ScannerViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ScannerViewModel';

  static bool _$isLoading(ScannerViewModel v) => v.isLoading;
  static const Field<ScannerViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<ScannerViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static ScannerViewModel _instantiate(DecodingData data) {
    return ScannerViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static ScannerViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ScannerViewModel>(map);
  }

  static ScannerViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<ScannerViewModel>(json);
  }
}

mixin ScannerViewModelMappable {
  String toJson() {
    return ScannerViewModelMapper.ensureInitialized()
        .encodeJson<ScannerViewModel>(this as ScannerViewModel);
  }

  Map<String, dynamic> toMap() {
    return ScannerViewModelMapper.ensureInitialized()
        .encodeMap<ScannerViewModel>(this as ScannerViewModel);
  }

  ScannerViewModelCopyWith<ScannerViewModel, ScannerViewModel, ScannerViewModel>
  get copyWith =>
      _ScannerViewModelCopyWithImpl<ScannerViewModel, ScannerViewModel>(
        this as ScannerViewModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ScannerViewModelMapper.ensureInitialized().stringifyValue(
      this as ScannerViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ScannerViewModelMapper.ensureInitialized().equalsValue(
      this as ScannerViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ScannerViewModelMapper.ensureInitialized().hashValue(
      this as ScannerViewModel,
    );
  }
}

extension ScannerViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ScannerViewModel, $Out> {
  ScannerViewModelCopyWith<$R, ScannerViewModel, $Out>
  get $asScannerViewModel =>
      $base.as((v, t, t2) => _ScannerViewModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ScannerViewModelCopyWith<$R, $In extends ScannerViewModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  ScannerViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ScannerViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ScannerViewModel, $Out>
    implements ScannerViewModelCopyWith<$R, ScannerViewModel, $Out> {
  _ScannerViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ScannerViewModel> $mapper =
      ScannerViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  ScannerViewModel $make(CopyWithData data) =>
      ScannerViewModel(isLoading: data.get(#isLoading, or: $value.isLoading));

  @override
  ScannerViewModelCopyWith<$R2, ScannerViewModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ScannerViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

