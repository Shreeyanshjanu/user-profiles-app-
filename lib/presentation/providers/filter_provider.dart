import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user_provider.dart';

// Provider to store selected country
final selectedCountryProvider = StateProvider<String?>((ref) => null);

// Provider that filters users based on selected country
final filteredUsersProvider = Provider((ref) {
  final usersAsync = ref.watch(usersProvider);
  final selectedCountry = ref.watch(selectedCountryProvider);

  return usersAsync.whenData((users) {
    if (selectedCountry == null || selectedCountry.isEmpty) {
      return users; // Return all users if no filter
    }
    // Filter users by country
    return users.where((user) => user.country == selectedCountry).toList();
  });
});

// Provider to get list of all available countries
final availableCountriesProvider = Provider((ref) {
  final usersAsync = ref.watch(usersProvider);
  
  return usersAsync.whenData((users) {
    // Get unique countries and sort them
    final countries = users.map((user) => user.country).toSet().toList();
    countries.sort();
    return countries;
  });
});
