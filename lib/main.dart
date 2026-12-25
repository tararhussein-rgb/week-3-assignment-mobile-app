
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const CommunityHubApp());
}

// Main application
class CommunityHubApp extends StatelessWidget {
  const CommunityHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Community Hub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const CommunityHomePage(),
    );
  }
}

// Business Listing model
class Listing {
  final String name;
  final String category;
  final String description;
  final String? location;
  final String? phone;
  final IconData icon;
  final Color color;

  const Listing({
    required this.name,
    required this.category,
    required this.description,
    this.location,
    this.phone,
    required this.icon,
    required this.color,
  });
}

// Home screen
class CommunityHomePage extends StatelessWidget {
  const CommunityHomePage({super.key});

  // Business listing objects
  final List<Listing> listings = const [
    Listing(
      name: 'Hassan Restaurant',
      category: 'Restaurant',
      description: 'Fresh meals and delicious local food.',
      location: 'Dadaab',
      phone: '0712345678',
      icon: Icons.restaurant,
      color: Colors.orange,
    ),
    Listing(
      name: 'Tarar Mini Market',
      category: 'Shopping',
      description: 'Groceries and household essentials.',
      location: 'Dadaab',
      icon: Icons.shopping_bag,
      color: Colors.green,
    ),
    Listing(
      name: 'Abdi Barber Shop',
      category: 'Barbershop',
      description: 'Professional haircut and grooming services.',
      location: 'Dadaab',
      phone: '0723456789',
      icon: Icons.content_cut,
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Community Hub',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue.shade800,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Screen heading
          const Text(
            'Welcome to Community Hub!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover local businesses and services in your community.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Community Businesses',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Display business listings
          ...listings.map(
            (listing) => buildListingCard(listing),
          ),
        ],
      ),
    );
  }

  // Reusable business card widget
  Widget buildListingCard(Listing listing) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Business category icon
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: listing.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              listing.icon,
              color: listing.color,
              size: 30,
            ),
          ),

          const SizedBox(width: 16),

          // Business information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listing.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  listing.category,
                  style: TextStyle(
                    color: listing.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  listing.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      listing.location ?? 'Location unavailable',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                if (listing.phone != null) ...[
                  const SizedBox(height: 5),
                  Text(
                    'Phone: ${listing.phone}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
