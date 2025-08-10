// lib/promocodes_full_list_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/promocode_details_page.dart'; // Import for navigation
import 'package:iesc_app/models/promocode.dart'; // Import Promocode model from models directory

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// Promocode class is now defined in models/promocode.dart

class PromocodesFullListPage extends StatefulWidget {
  const PromocodesFullListPage({super.key});

  @override
  State<PromocodesFullListPage> createState() => _PromocodesFullListPageState();
}

class _PromocodesFullListPageState extends State<PromocodesFullListPage> {
  String? _selectedCategory; // State for category filter

  final List<String> _categories = [
    'All', 'Food & Beverage', 'Shopping', 'Services', 'Events',
  ];

  // Mock list of all available promocodes
  final List<Promocode> _allPromocodes = [
    Promocode(
      title: 'Campus Cafe Discount',
      brief: 'Get 15% off all hot beverages at Campus Cafe!',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Cafe',
    ),
    Promocode(
      title: 'Student Store Deal',
      brief: '10% off on all stationery items and tech accessories.',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Store',
    ),
    Promocode(
      title: 'Local Bookstore Offer',
      brief: 'Buy one, get one 50% off on selected titles at "The Book Nook".',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Book',
    ),
    Promocode(
      title: 'Gym Membership Discount',
      brief: '20% off annual gym membership for IESC students.',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Gym',
    ),
    Promocode(
      title: 'Pizza Palace Special',
      brief: 'Large pizza + soft drink for only \$10!',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Pizza',
    ),
    Promocode(
      title: 'Hair Salon Offer',
      brief: 'First-time haircut 30% off.',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Salon',
    ),
  ];

  List<Promocode> get _filteredPromocodes {
    if (_selectedCategory == null || _selectedCategory == 'All') {
      return _allPromocodes;
    }
    // Simple mock filtering based on title for demonstration
    return _allPromocodes.where((promo) {
      if (_selectedCategory == 'Food & Beverage') {
        return promo.title.toLowerCase().contains('cafe') || promo.title.toLowerCase().contains('pizza');
      } else if (_selectedCategory == 'Shopping') {
        return promo.title.toLowerCase().contains('store') || promo.title.toLowerCase().contains('bookstore');
      } else if (_selectedCategory == 'Services') {
        return promo.title.toLowerCase().contains('gym') || promo.title.toLowerCase().contains('salon');
      }
      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'All Promocodes',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24, // Consistent with other secondary screens
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Categories Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: SizedBox(
                height: 40, // Fixed height for category chips
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = _selectedCategory == category || (_selectedCategory == null && category == 'All');
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: isSelected,
                        selectedColor: kPrimaryPink,
                        labelStyle: TextStyle(
                          color: isSelected ? kBackgroundColor : kTextColor.withOpacity(0.8),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        backgroundColor: kTextColor.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color: isSelected ? kPrimaryPink : kTextColor.withOpacity(0.2),
                          ),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = selected ? category : null;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: _filteredPromocodes.isEmpty
                  ? Center(
                      child: Text(
                        'No promocodes found for this category.',
                        style: TextStyle(fontSize: 18, color: kTextColor.withOpacity(0.7)),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: _filteredPromocodes.length,
                      itemBuilder: (context, index) {
                        final promocode = _filteredPromocodes[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          color: kBackgroundColor,
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                promocode.imageAssetPath,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    color: kPrimaryPink.withOpacity(0.2),
                                    child: const Icon(Icons.discount, color: kPrimaryPink, size: 40),
                                  );
                                },
                              ),
                            ),
                            title: Text(
                              promocode.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: kTextColor),
                            ),
                            subtitle: Text(
                              promocode.brief,
                              style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.7)),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 16),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PromocodeDetailsPage(promocode: promocode),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
