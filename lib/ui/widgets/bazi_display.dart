import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class BaziDisplay extends StatelessWidget {
  final Map<String, String> bazi;
  final String xingyun;

  const BaziDisplay({
    super.key,
    required this.bazi,
    required this.xingyun,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 八字四柱
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildZhu(bazi['year'] ?? '', '年'),
                _buildZhu(bazi['month'] ?? '', '月'),
                _buildZhu(bazi['day'] ?? '', '日'),
                _buildZhu(bazi['hour'] ?? '', '时'),
              ],
            ),
            const SizedBox(height: 16),
            // 星运
            if (xingyun.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.gold.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '🏆 $xingyun 🏆',
                  style: const TextStyle(
                    color: AppTheme.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildZhu(String text, String label) {
    return Column(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            letterSpacing: 8,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[400],
          ),
        ),
      ],
    );
  }
}
