import 'package:flutter/material.dart';

class ShenShaCard extends StatelessWidget {
  final Map<String, List<String>> shensha;

  const ShenShaCard({
    super.key,
    required this.shensha,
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
                  '神煞',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '详情 >',
                  style: TextStyle(color: Colors.grey[400]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildShenshaSection('年柱', shensha['年柱'] ?? []),
            const SizedBox(height: 8),
            _buildShenshaSection('月柱', shensha['月柱'] ?? []),
            const SizedBox(height: 8),
            _buildShenshaSection('日柱', shensha['日柱'] ?? []),
            const SizedBox(height: 8),
            _buildShenshaSection('时柱', shensha['时柱'] ?? []),
          ],
        ),
      ),
    );
  }

  Widget _buildShenshaSection(String label, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[400]),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: items.map((item) => _buildShenshaChip(item)).toList(),
        ),
      ],
    );
  }

  Widget _buildShenshaChip(String text) {
    final isGood = text.contains('贵人') || text.contains('德');
    final color = isGood ? Colors.amber : Colors.redAccent;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: color,
        ),
      ),
    );
  }
}
