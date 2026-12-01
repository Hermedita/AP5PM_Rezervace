import 'dart:math';
import 'package:flutter/material.dart';

import '../data/menuItem_data.dart';
import '../data/restaurant_data.dart';
import '../models/menuItem.dart';
import '../models/restaurant.dart';


/*
|----------|
|   img    |
|          |
|  price Kč|
|----------|
menuitem.name
restuarant.name
*/


class RandomMenuItemsRow extends StatefulWidget {
  const RandomMenuItemsRow({
    super.key,
    this.itemShowCount = 8,
    this.onItemTap,
  });

  final int itemShowCount;

  final void Function(MenuItem item, String restaurantId)? onItemTap;

  @override
  State<RandomMenuItemsRow> createState() => _RandomMenuItemsRowState();
}

class _RandomMenuItemsRowState extends State<RandomMenuItemsRow> {
  late final List<MenuItem> _items;
  late final Map<String, String> _restaurantNames;

  @override
  void initState() {
    super.initState();

    _restaurantNames = {for (final r in restaurants) r.id.toString(): r.name};

    final shuffled = List<MenuItem>.from(menuitems)..shuffle(Random());
    _items = shuffled.take(widget.itemShowCount).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final item = _items[i];
          final restaurantName = _restaurantNames[item.restaurantid.toString()] ?? 'Unknown';

          return _MenuItemCard(
            item: item,
            restaurantName: restaurantName,
            onTap: () => widget.onItemTap?.call(item, item.restaurantid.toString()),
          );
        },
      ),
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  const _MenuItemCard({
    required this.item,
    required this.restaurantName,
    required this.onTap,
  });

  final MenuItem item;
  final String restaurantName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // img s cenou
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 140,
                height: 120,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildImage(item.image),
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${item.price.toStringAsFixed(0)} Kč',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            // menu item name
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            // restaurant name
            Text(
              restaurantName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    final placeholder = Container(
      color: Colors.grey[500],
      child: Icon(Icons.fastfood, color: Colors.grey[900],),
    );

    if (path.startsWith('http')) {
      return Image.network(path,
          fit: BoxFit.cover, errorBuilder: (_, _, _) => placeholder);
    }
    return Image.asset(path,
        fit: BoxFit.cover, errorBuilder: (_, _, _) => placeholder);
  }
}