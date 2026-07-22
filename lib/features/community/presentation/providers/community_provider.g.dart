// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(communityPosts)
final communityPostsProvider = CommunityPostsProvider._();

final class CommunityPostsProvider
    extends
        $FunctionalProvider<
          List<CommunityPost>,
          List<CommunityPost>,
          List<CommunityPost>
        >
    with $Provider<List<CommunityPost>> {
  CommunityPostsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityPostsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityPostsHash();

  @$internal
  @override
  $ProviderElement<List<CommunityPost>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<CommunityPost> create(Ref ref) {
    return communityPosts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CommunityPost> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CommunityPost>>(value),
    );
  }
}

String _$communityPostsHash() => r'f3b8912d042ee944c03ead8f23eae6c5bfc6b2c7';
