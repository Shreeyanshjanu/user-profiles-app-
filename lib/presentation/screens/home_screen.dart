// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/user_provider.dart';
// import '../widgets/user_card.dart';

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Watch users provider
//     final usersAsync = ref.watch(usersProvider);

//     return Scaffold(
//       body: usersAsync.when(
//         // When data is loaded successfully
//         data: (users) {
//           return RefreshIndicator(
//             onRefresh: () async {
//               // Pull to refresh - refetch data
//               ref.invalidate(usersProvider);
//             },
//             child: GridView.builder(
//               padding: const EdgeInsets.all(16),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2, // 2 columns
//                 childAspectRatio: 0.7, // Card height ratio
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//               ),
//               itemCount: users.length,
//               itemBuilder: (context, index) {
//                 return UserCard(user: users[index]);
//               },
//             ),
//           );
//         },

//         // While loading
//         loading: () => const Center(child: CircularProgressIndicator()),

//         // If error occurs
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error_outline, size: 48, color: Colors.red),
//               const SizedBox(height: 16),
//               Text(
//                 'Error: ${error.toString()}',
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 16),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref.invalidate(usersProvider),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_provider.dart';
import '../providers/filter_provider.dart';
import '../widgets/user_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredUsersAsync = ref.watch(filteredUsersProvider);
    final availableCountriesAsync = ref.watch(availableCountriesProvider);
    final selectedCountry = ref.watch(selectedCountryProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        title: const Text(
          'Home screen',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Filter Button
          availableCountriesAsync.when(
            data: (countries) {
              return PopupMenuButton<String>(
                icon: Stack(
                  children: [
                    const Icon(Icons.filter_list, color: Colors.white),
                    if (selectedCountry != null)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 8,
                            minHeight: 8,
                          ),
                        ),
                      ),
                  ],
                ),
                tooltip: 'Filter by country',
                color: const Color(0xFF2A2A2A),
                onSelected: (country) {
                  if (country == 'All') {
                    ref.read(selectedCountryProvider.notifier).state = null;
                  } else {
                    ref.read(selectedCountryProvider.notifier).state = country;
                  }
                },
                itemBuilder: (context) {
                  return [
                    // All Countries Option
                    PopupMenuItem(
                      value: 'All',
                      child: Row(
                        children: [
                          Icon(
                            selectedCountry == null ? Icons.check : Icons.public,
                            size: 20,
                            color: selectedCountry == null ? Colors.blue : Colors.white,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'All Countries',
                            style: TextStyle(
                              color: selectedCountry == null ? Colors.blue : Colors.white,
                              fontWeight: selectedCountry == null 
                                  ? FontWeight.bold 
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    // Individual Country Options
                    ...countries.map((country) {
                      final isSelected = selectedCountry == country;
                      return PopupMenuItem(
                        value: country,
                        child: Row(
                          children: [
                            Icon(
                              isSelected ? Icons.check : Icons.location_on_outlined,
                              size: 20,
                              color: isSelected ? Colors.blue : Colors.white70,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              country,
                              style: TextStyle(
                                color: isSelected ? Colors.blue : Colors.white,
                                fontWeight: isSelected 
                                    ? FontWeight.bold 
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ];
                },
              );
            },
            loading: () => const SizedBox(width: 48),
            error: (_, __) => const SizedBox(width: 48),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Filter Chip (shows active filter)
          if (selectedCountry != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.blue.withOpacity(0.1),
              child: Row(
                children: [
                  const Icon(Icons.filter_alt, color: Colors.blue, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Filtered by: $selectedCountry',
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.blue, size: 20),
                    onPressed: () {
                      ref.read(selectedCountryProvider.notifier).state = null;
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),

          // User Grid
          Expanded(
            child: filteredUsersAsync.when(
              data: (users) {
                if (users.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No users found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[400],
                          ),
                        ),
                        if (selectedCountry != null) ...[
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              ref.read(selectedCountryProvider.notifier).state = null;
                            },
                            child: const Text('Clear filter'),
                          ),
                        ],
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(usersProvider);
                  },
                  backgroundColor: Colors.white,
                  color: Colors.blue,
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      return UserCard(user: users[index]);
                    },
                  ),
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${error.toString()}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref.invalidate(usersProvider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
