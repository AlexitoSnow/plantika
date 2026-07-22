// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bot_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BotChatNotifier)
final botChatProvider = BotChatNotifierProvider._();

final class BotChatNotifierProvider
    extends $NotifierProvider<BotChatNotifier, List<ChatMessage>> {
  BotChatNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'botChatProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$botChatNotifierHash();

  @$internal
  @override
  BotChatNotifier create() => BotChatNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ChatMessage> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ChatMessage>>(value),
    );
  }
}

String _$botChatNotifierHash() => r'675fe208f49793bccdebe5640cb5da5579477c3e';

abstract class _$BotChatNotifier extends $Notifier<List<ChatMessage>> {
  List<ChatMessage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<ChatMessage>, List<ChatMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<ChatMessage>, List<ChatMessage>>,
              List<ChatMessage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
