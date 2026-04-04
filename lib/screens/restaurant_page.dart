// 1
import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../components/restaurant_item.dart';
// 2
class RestaurantPage extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantPage({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  static const desktopThreshold = 700;
  static const double largeScreenPercentage = 0.9;
  static const double maxWidth = 1000;

  double _calculateConstrainedWidth(double screenWidth) {
    return (screenWidth > desktopThreshold
            ? screenWidth * largeScreenPercentage
            : screenWidth)
        .clamp(0.0, maxWidth);
  }

  int calculateColumnCount(double screenWidth) {
    return screenWidth > desktopThreshold ? 2 : 1;
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 250,
      flexibleSpace: FlexibleSpaceBar(
        background: Image.asset(
          widget.restaurant.imageUrl,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildInfoSection() {
    final restaurant = widget.restaurant;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(restaurant.name,
                style: Theme.of(context).textTheme.headlineSmall),
            Text(restaurant.address),
            Text(restaurant.getRatingAndDistance()),
            Text(restaurant.attributes),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem(int index) {
    final item = widget.restaurant.items[index];
    return Card(
      child: Center(child: Text(item.name)),
    );
  }

  GridView _buildGridView(int columns) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.restaurant.items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 3,
      ),
      itemBuilder: (context, index) => _buildGridItem(index),
    );
  }

  SliverToBoxAdapter _buildGridSection() {
    final columns =
        calculateColumnCount(MediaQuery.of(context).size.width);

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sectionTitle('Menu'),
            _buildGridView(columns),
          ],
        ),
      ),
    );
  }

  CustomScrollView _buildCustomScrollView() {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(),
        _buildInfoSection(),
        _buildGridSection(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final width =
        _calculateConstrainedWidth(MediaQuery.of(context).size.width);

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: width,
          child: _buildCustomScrollView(),
        ),
      ),
    );
  }
}