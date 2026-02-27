import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ShishenCard extends StatelessWidget {
  final List<String> zhuxing;

  const ShishenCard({
    super.key,
    required this.zhuxing,
  });

  @override
  Widget build(BuildContext context) {
    final labels = ['年', '月', '日', '时'];
    final positions = ['年柱', '月柱', '日柱', '时柱'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '十神',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '展开',
                  style: TextStyle(color: Colors.grey[400]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(4, (index) {
                final shishen = zhuxing.length > index ? zhuxing[index] : '';
                return _buildShishenChip(shishen, labels[index], positions[index]);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShishenChip(String shishen, String label, String position) {
    final color = AppTheme.shishenColors[shishen] ?? Colors.grey;
    
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color),
          ),
          child: Text(
            shishen,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[400]),
        ),
        Text(
          position,
          style: TextStyle(fontSize: 10, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
