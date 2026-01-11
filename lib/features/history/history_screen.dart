import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/gradient_scaffold.dart';
import '../../widgets/snap_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'History',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Your recent captures',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search_rounded),
                      color: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
            ),
            _buildTimelineSection('TODAY', [
              _HistoryItem(
                title: 'Weekly Groceries',
                time: '14:20',
                itemCount: 12,
                type: HistoryItemType.scan,
                items: ['🥗', '🥖', '🥛', '+9'],
              ),
              _HistoryItem(
                title: 'Work To-Do',
                time: '09:45',
                itemCount: 5,
                type: HistoryItemType.voice,
                items: ['💻', '📊', '+3'],
              ),
            ]),
            _buildTimelineSection('YESTERDAY', [
              _HistoryItem(
                title: 'Sunday Meal Prep',
                time: '18:10',
                itemCount: 24,
                type: HistoryItemType.scan,
                items: ['🍖', '🍔', '+22'],
              ),
              _HistoryItem(
                title: 'Hardware Store',
                time: '11:00',
                itemCount: 3,
                type: HistoryItemType.manual,
                items: ['🔧', '+2'],
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineSection(String title, List<Widget> items) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.only(left: 4),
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
            const SizedBox(height: 12),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: item,
            )),
          ],
        ),
      ),
    );
  }
}

enum HistoryItemType { scan, voice, manual }

class _HistoryItem extends StatelessWidget {
  final String title;
  final String time;
  final int itemCount;
  final HistoryItemType type;
  final List<String> items;

  const _HistoryItem({
    required this.title,
    required this.time,
    required this.itemCount,
    required this.type,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return SnapCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$time • $itemCount items',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              _buildTypeBadge(),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: items.map((emoji) {
              return Container(
                margin: const EdgeInsets.only(right: 8),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getTypeColor().withAlpha(26),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    emoji,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeBadge() {
    IconData icon;
    String label;
    
    switch (type) {
      case HistoryItemType.scan:
        icon = Icons.qr_code_scanner_rounded;
        label = 'SCAN';
        break;
      case HistoryItemType.voice:
        icon = Icons.mic_rounded;
        label = 'VOICE';
        break;
      case HistoryItemType.manual:
        icon = Icons.edit_rounded;
        label = 'MANUAL';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getTypeColor().withAlpha(38),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: _getTypeColor()),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _getTypeColor(),
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor() {
    switch (type) {
      case HistoryItemType.scan:
        return const Color(0xFF6366F1);
      case HistoryItemType.voice:
        return const Color(0xFF8B5CF6);
      case HistoryItemType.manual:
        return AppColors.textSecondary;
    }
  }
}
