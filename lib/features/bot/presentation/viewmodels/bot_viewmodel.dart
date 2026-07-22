import 'package:dart_mappable/dart_mappable.dart';

part 'bot_viewmodel.mapper.dart';

@MappableClass()
class BotViewModel with BotViewModelMappable {
  const BotViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}
