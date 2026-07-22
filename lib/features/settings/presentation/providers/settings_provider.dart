import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/settings/domain/domain.dart';

part 'settings_provider.g.dart';

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  UserProfile build() {
    return const UserProfile();
  }

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateAge(int age) {
    state = state.copyWith(age: age);
  }

  void updateLocation(String location) {
    state = state.copyWith(location: location);
  }

  void updatePaymentMethod(String method) {
    state = state.copyWith(paymentMethod: method);
  }

  void toggleFavoritePlant(String plant) {
    final updated = Set<String>.from(state.favoritePlants);
    if (updated.contains(plant)) {
      updated.remove(plant);
    } else {
      updated.add(plant);
    }
    state = state.copyWith(favoritePlants: updated);
  }
}
