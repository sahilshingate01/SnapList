import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/snap_card.dart';

class ListDetailScreen extends StatefulWidget {
  final int listId;
  final String listTitle;
  final Color listColor;

  const ListDetailScreen({
    super.key,
    required this.listId,
    required this.listTitle,
    required this.listColor,
  });

  @override
  State<ListDetailScreen> createState() => _ListDetailScreenState();
}

class _ListDetailScreenState extends State<ListDetailScreen> {
  final TextEditingController _itemController = TextEditingController();
  
  // Mock data
  final List<Map<String, dynamic>> _items = [
    {'title': 'Fresh Avocados', 'subtitle': '3 units • Ripe', 'done': false},
    {'title': 'Baby Spinach', 'subtitle': '1 bag • Organic', 'done': false},
    {'title': 'Whole Milk', 'subtitle': '2 cartons', 'done': false},
    {'title': 'Brown Eggs', 'subtitle': '12-pack', 'done': true},
    {'title': 'Greek Yogurt', 'subtitle': 'Vanilla 32oz', 'done': true},
  ];

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: widget.listColor,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildAddItemBar(),
                  const SizedBox(height: 24),
                  _buildSection('PRODUCE', [_items[0], _items[1]]),
                  const SizedBox(height: 16),
                  _buildSection('DAIRY & EGGS', [_items[2], _items[3], _items[4]]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.listTitle,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.share_rounded,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddItemBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            color: AppColors.textSecondary.withAlpha(128),
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _itemController,
              decoration: InputDecoration(
                hintText: 'Add new item...',
                hintStyle: TextStyle(
                  color: AppColors.textSecondary.withAlpha(128),
                ),
                border: InputBorder.none,
                isDense: true,
              ),
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          InkWell(
            onTap: () {
              if (_itemController.text.isNotEmpty) {
                // Add item logic
                _itemController.clear();
              }
            },
            borderRadius: BorderRadius.circular(999),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: widget.listColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Map<String, dynamic>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...items.map((item) => _buildListItem(item)),
      ],
    );
  }

  Widget _buildListItem(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Dismissible(
        key: Key(item['title']),
        background: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.success,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.centerLeft,
          child: const Icon(Icons.check_rounded, color: Colors.white),
        ),
        secondaryBackground: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.centerRight,
          child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
        ),
        child: SnapCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    item['done'] = !item['done'];
                  });
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: item['done']
                        ? widget.listColor
                        : Colors.transparent,
                    border: Border.all(
                      color: item['done']
                          ? widget.listColor
                          : AppColors.border,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: item['done']
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 16,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: item['done']
                            ? AppColors.textSecondary
                            : AppColors.textPrimary,
                        decoration: item['done']
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    if (item['subtitle'] != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        item['subtitle'],
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.drag_handle_rounded,
                color: AppColors.textSecondary.withAlpha(77),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
