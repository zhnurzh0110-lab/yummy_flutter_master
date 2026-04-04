import 'package:flutter/material.dart';
import '../../models/food_category.dart';
import '../../components/category_card.dart';
//import '../models/food_category.dart';

class CategorySection extends StatelessWidget {
  final List<FoodCategory> categories;

  const CategorySection({
    super.key,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    // Return empty widget if no categories
    if (categories.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
            child: Text(
              'Categories',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Horizontal scrollable list of category cards
          SizedBox(
            height: 250, // required height for horizontal ListView
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              separatorBuilder: (context, index) =>
                  const SizedBox(width: 8), // spacing between cards
              itemBuilder: (context, index) {
                final category = categories[index];
                return SizedBox(
                  width: 200,
                  child: CategoryCard(
                    category: category,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}