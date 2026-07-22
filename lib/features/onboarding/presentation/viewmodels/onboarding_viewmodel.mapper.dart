// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'onboarding_viewmodel.dart';

class OnboardingViewModelMapper extends ClassMapperBase<OnboardingViewModel> {
  OnboardingViewModelMapper._();

  static OnboardingViewModelMapper? _instance;
  static OnboardingViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OnboardingViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'OnboardingViewModel';

  static bool _$isLoading(OnboardingViewModel v) => v.isLoading;
  static const Field<OnboardingViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<OnboardingViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static OnboardingViewModel _instantiate(DecodingData data) {
    return OnboardingViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static OnboardingViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OnboardingViewModel>(map);
  }

  static OnboardingViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<OnboardingViewModel>(json);
  }
}

mixin OnboardingViewModelMappable {
  String toJson() {
    return OnboardingViewModelMapper.ensureInitialized()
        .encodeJson<OnboardingViewModel>(this as OnboardingViewModel);
  }

  Map<String, dynamic> toMap() {
    return OnboardingViewModelMapper.ensureInitialized()
        .encodeMap<OnboardingViewModel>(this as OnboardingViewModel);
  }

  OnboardingViewModelCopyWith<
    OnboardingViewModel,
    OnboardingViewModel,
    OnboardingViewModel
  >
  get copyWith =>
      _OnboardingViewModelCopyWithImpl<
        OnboardingViewModel,
        OnboardingViewModel
      >(this as OnboardingViewModel, $identity, $identity);
  @override
  String toString() {
    return OnboardingViewModelMapper.ensureInitialized().stringifyValue(
      this as OnboardingViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return OnboardingViewModelMapper.ensureInitialized().equalsValue(
      this as OnboardingViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return OnboardingViewModelMapper.ensureInitialized().hashValue(
      this as OnboardingViewModel,
    );
  }
}

extension OnboardingViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OnboardingViewModel, $Out> {
  OnboardingViewModelCopyWith<$R, OnboardingViewModel, $Out>
  get $asOnboardingViewModel => $base.as(
    (v, t, t2) => _OnboardingViewModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class OnboardingViewModelCopyWith<
  $R,
  $In extends OnboardingViewModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  OnboardingViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _OnboardingViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OnboardingViewModel, $Out>
    implements OnboardingViewModelCopyWith<$R, OnboardingViewModel, $Out> {
  _OnboardingViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OnboardingViewModel> $mapper =
      OnboardingViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  OnboardingViewModel $make(CopyWithData data) => OnboardingViewModel(
    isLoading: data.get(#isLoading, or: $value.isLoading),
  );

  @override
  OnboardingViewModelCopyWith<$R2, OnboardingViewModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _OnboardingViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

