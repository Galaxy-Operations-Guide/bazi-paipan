import 'package:flutter/material.dart';

class NayinCard extends StatelessWidget {
  final Map<String, String> nayin;

  const NayinCard({
    super.key,
    required this.nayin,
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
                  '纳音五行',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '展开',
                  style: TextStyle(color: Colors.grey[400]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildNayinChip('年', nayin['年'] ?? ''),
                _buildNayinChip('月', nayin['月'] ?? ''),
                _buildNayinChip('日', nayin['日'] ?? ''),
                _buildNayinChip('时', nayin['时'] ?? ''),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNayinChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey[400]),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}
