class UserProfile {
  final String name;
  final String email;
  final int age;
  final String location;
  final String paymentMethod;
  final Set<String> favoritePlants;

  const UserProfile({
    this.name = '',
    this.email = '',
    this.age = 22,
    this.location = '',
    this.paymentMethod = 'Transaccional',
    this.favoritePlants = const {'Monstera'},
  });

  UserProfile copyWith({
    String? name,
    String? email,
    int? age,
    String? location,
    String? paymentMethod,
    Set<String>? favoritePlants,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
      location: location ?? this.location,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      favoritePlants: favoritePlants ?? this.favoritePlants,
    );
  }
}
