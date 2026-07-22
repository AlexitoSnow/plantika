import 'package:dart_mappable/dart_mappable.dart';

part 'notifications_viewmodel.mapper.dart';

@MappableClass()
class NotificationsViewModel with NotificationsViewModelMappable {
  const NotificationsViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}
