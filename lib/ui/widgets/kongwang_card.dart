import 'package:flutter/material.dart';

class KongWangCard extends StatelessWidget {
  final Map<String, String> kongwang;

  const KongWangCard({
    super.key,
    required this.kongwang,
  });

  @override
  Widget build(BuildContext context) {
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
                  '空亡',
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
              children: [
                _buildKongWangItem('年', kongwang['年'] ?? ''),
                _buildKongWangItem('月', kongwang['月'] ?? ''),
                _buildKongWangItem('日', kongwang['日'] ?? ''),
                _buildKongWangItem('时', kongwang['时'] ?? ''),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKongWangItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[400]),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.2),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
