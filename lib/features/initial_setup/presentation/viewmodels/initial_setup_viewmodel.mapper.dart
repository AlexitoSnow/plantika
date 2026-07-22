// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'initial_setup_viewmodel.dart';

class InitialSetupViewModelMapper
    extends ClassMapperBase<InitialSetupViewModel> {
  InitialSetupViewModelMapper._();

  static InitialSetupViewModelMapper? _instance;
  static InitialSetupViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = InitialSetupViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'InitialSetupViewModel';

  static bool _$isLoading(InitialSetupViewModel v) => v.isLoading;
  static const Field<InitialSetupViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<InitialSetupViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static InitialSetupViewModel _instantiate(DecodingData data) {
    return InitialSetupViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static InitialSetupViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<InitialSetupViewModel>(map);
  }

  static InitialSetupViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<InitialSetupViewModel>(json);
  }
}

mixin InitialSetupViewModelMappable {
  String toJson() {
    return InitialSetupViewModelMapper.ensureInitialized()
        .encodeJson<InitialSetupViewModel>(this as InitialSetupViewModel);
  }

  Map<String, dynamic> toMap() {
    return InitialSetupViewModelMapper.ensureInitialized()
        .encodeMap<InitialSetupViewModel>(this as InitialSetupViewModel);
  }

  InitialSetupViewModelCopyWith<
    InitialSetupViewModel,
    InitialSetupViewModel,
    InitialSetupViewModel
  >
  get copyWith =>
      _InitialSetupViewModelCopyWithImpl<
        InitialSetupViewModel,
        InitialSetupViewModel
      >(this as InitialSetupViewModel, $identity, $identity);
  @override
  String toString() {
    return InitialSetupViewModelMapper.ensureInitialized().stringifyValue(
      this as InitialSetupViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return InitialSetupViewModelMapper.ensureInitialized().equalsValue(
      this as InitialSetupViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return InitialSetupViewModelMapper.ensureInitialized().hashValue(
      this as InitialSetupViewModel,
    );
  }
}

extension InitialSetupViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, InitialSetupViewModel, $Out> {
  InitialSetupViewModelCopyWith<$R, InitialSetupViewModel, $Out>
  get $asInitialSetupViewModel => $base.as(
    (v, t, t2) => _InitialSetupViewModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class InitialSetupViewModelCopyWith<
  $R,
  $In extends InitialSetupViewModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  InitialSetupViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _InitialSetupViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, InitialSetupViewModel, $Out>
    implements InitialSetupViewModelCopyWith<$R, InitialSetupViewModel, $Out> {
  _InitialSetupViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<InitialSetupViewModel> $mapper =
      InitialSetupViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  InitialSetupViewModel $make(CopyWithData data) => InitialSetupViewModel(
    isLoading: data.get(#isLoading, or: $value.isLoading),
  );

  @override
  InitialSetupViewModelCopyWith<$R2, InitialSetupViewModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _InitialSetupViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

