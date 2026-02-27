import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/models/bazi_record.dart';
import '../../../../core/theme/app_theme.dart';
import '../../widgets/bazi_display.dart';
import '../../widgets/shishen_card.dart';
import '../../widgets/nayin_card.dart';
import '../../widgets/kongwang_card.dart';
import '../../widgets/shensha_card.dart';
import '../../widgets/dayun_card.dart';

class ResultPage extends ConsumerStatefulWidget {
  final String? name;
  final DateTime birthDate;
  final TimeOfDay birthTime;
  final String gender;
  final bool isSolarTerm;

  const ResultPage({
    super.key,
    this.name,
    required this.birthDate,
    required this.birthTime,
    required this.gender,
    required this.isSolarTerm,
  });

  @override
  ConsumerState<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends ConsumerState<ResultPage> {
  late Map<String, dynamic> _result = {};

  @override
  void initState() {
    super.initState();
    _calculateBazi();
  }

  void _calculateBazi() {
    // 这里调用核心算法
    // TODO: 接入酥饼写的算法
    _result = {
      'bazi': {
        'year': '戊寅',
        'month': '庚申',
        'day': '戊子',
        'hour': '甲寅',
      },
      'tiangan': ['戊', '庚', '戊', '甲'],
      'dizhi': ['寅', '申', '子', '寅'],
      'zhuxing': ['偏官', '正印', '比肩', '七杀'],
      'nayin': {
        '年': '城头土',
        '月': '石榴木',
        '日': '霹雳火',
        '时': '大溪水',
      },
      'kongwang': {
        '年': '申酉',
        '月': '戌亥',
        '日': '寅卯',
        '时': '戌亥',
      },
      'xingyun': '杀印相生',
      'dayun': [
        {'age': '1-10', 'ganzhi': '辛酉'},
        {'age': '11-20', 'ganzhi': '壬戌'},
        {'age': '21-30', 'ganzhi': '癸亥'},
        {'age': '31-40', 'ganzhi': '甲子'},
      ],
      'liunian': {
        '2026': {'ganzhi': '丙寅'},
      },
    };
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('排盘结果'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 八字展示
            BaziDisplay(
              bazi: _result['bazi'] ?? {},
              xingyun: _result['xingyun'] ?? '',
            ),
            const SizedBox(height: 16),
            
            // 基础信息
            _buildInfoCard(),
            const SizedBox(height: 16),
            
            // 十神
            ShishenCard(zhuxing: _result['zhuxing'] ?? []),
            const SizedBox(height: 16),
            
            // 纳音
            NayinCard(nayin: _result['nayin'] ?? {}),
            const SizedBox(height: 16),
            
            // 空亡
            KongWangCard(kongwang: _result['kongwang'] ?? {}),
            const SizedBox(height: 16),
            
            // 大运
            DayunCard(dayun: _result['dayun'] ?? []),
            const SizedBox(height: 24),
            
            // 保存按钮
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveRecord,
                    child: const Text('保存记录'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _shareResult,
                    child: const Text('分享'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    final zodiac = ['鼠', '牛', '虎', '兔', '龙', '蛇', '马', '羊', '猴', '鸡', '狗', '猪'];
    final yearIndex = (widget.birthDate.year - 1900) % 12;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '基础信息',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildInfoChip(widget.gender),
                const SizedBox(width: 8),
                _buildInfoChip(DateFormat('yyyy-MM-dd').format(widget.birthDate)),
                const SizedBox(width: 8),
                _buildInfoChip('${widget.birthTime.hour.toString().padLeft(2, '0')}:${widget.birthTime.minute.toString().padLeft(2, '0')}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildInfoChip('属${zodiac[yearIndex]}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }

  void _saveRecord() {
    // 保存到本地存储
    final record = BaziRecord(
      id: const Uuid().v4(),
      name: widget.name,
      birthDate: DateFormat('yyyy-MM-dd').format(widget.birthDate),
      birthTime: '${widget.birthTime.hour.toString().padLeft(2, '0')}:${widget.birthTime.minute.toString().padLeft(2, '0')}',
      gender: widget.gender,
      isSolarTerm: widget.isSolarTerm,
      result: _result,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    
    // TODO: 保存到 Hive
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('保存成功')),
    );
  }

  void _shareResult() {
    // TODO: 实现分享
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('分享功能开发中')),
    );
  }
}
