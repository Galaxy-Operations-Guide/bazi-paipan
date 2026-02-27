/// 大运流年计算
library;

import '../constants/jiazi.dart';
import 'bazi_calculator.dart';

/// 大运信息
class Dayun {
  final int index;       // 第几轮大运（1-8）
  final String age;       // 年龄范围，如 "1-10"
  final String ganzhi;   // 大运干支
  final List<String> shensha; // 神煞列表

  const Dayun({
    required this.index,
    required this.age,
    required this.ganzhi,
    required this.shensha,
  });
}

/// 流年信息
class Liunian {
  final int year;
  final String ganzhi;
  final List<String> shensha;

  const Liunian({
    required this.year,
    required this.ganzhi,
    required this.shensha,
  });
}

/// 大运计算器
class DayunCalculator {
  /// 计算大运
  /// 规则：
  /// - 阳男阴女顺排，阴男阳女逆排
  /// - 大运干支从月柱开始推算
  static List<Dayun> calculateDayun(BaziResult bazi, int currentYear) {
    final gender = bazi.gender;
    final riGan = bazi.riGan;
    final monthZhu = bazi.monthZhu;
    
    // 判断阴阳
    final riGanIndex = '甲乙丙丁戊己庚辛壬癸'.indexOf(riGan);
    final isYangGan = riGanIndex % 2 == 0; // 甲丙戊庚壬为阳
    
    // 判断顺逆
    final isShun = (gender == '男' && isYangGan) || (gender == '女' && !isYangGan);
    
    // 获取月柱索引
    final monthZhuIndex = Jiazi.ganzhi.indexOf(monthZhu);
    
    // 计算大运（每步大运10年）
    final dayunList = <Dayun>[];
    
    for (int i = 1; i <= 8; i++) {
      // 计算大运干支
      int dayunIndex;
      if (isShun) {
        // 顺排：月柱 + i
        dayunIndex = (monthZhuIndex + i) % 60;
      } else {
        // 逆排：月柱 - i
        dayunIndex = (monthZhuIndex - i) % 60;
        if (dayunIndex < 0) dayunIndex += 60;
      }
      
      final dayunGanzhi = Jiazi.getGanzhi(dayunIndex);
      
      // 计算年龄
      // 假设当前年份为起运点
      final startAge = i * 10 - 9; // 1-10, 11-20, ...
      final endAge = i * 10;
      
      // 简化：计算流年干支用于神煞
      final liunianGanzhi = _calculateLiunian(currentYear, dayunIndex);
      
      dayunList.add(Dayun(
        index: i,
        age: '$startAge-$endAge岁',
        ganzhi: dayunGanzhi,
        shensha: _getDayunShensha(dayunGanzhi, bazi),
      ));
    }
    
    return dayunList;
  }

  /// 计算流年
  static Map<int, Liunian> calculateLiunian(BaziResult bazi, int startYear, int endYear) {
    final result = <int, Liunian>{};
    
    // 日柱索引
    final dayZhuIndex = Jiazi.ganzhi.indexOf(bazi.dayZhu);
    
    for (int year = startYear; year <= endYear; year++) {
      // 流年干支 = 日柱 + (年份 - 出生年份)
      final yearDiff = year - 2024; // 简化基准年
      final liunianIndex = (dayZhuIndex + yearDiff) % 60;
      final liunianGanzhi = Jiazi.getGanzhi(liunianIndex);
      
      result[year] = Liunian(
        year: year,
        ganzhi: liunianGanzhi,
        shensha: _getLiunianShensha(liunianGanzhi, bazi),
      );
    }
    
    return result;
  }

  /// 辅助：计算流年干支
  static String _calculateLiunian(int year, int baseIndex) {
    // 简化：以2024年为基准
    final yearDiff = year - 2024;
    return Jiazi.getGanzhi((baseIndex + yearDiff) % 60);
  }

  /// 获取大运神煞（简化版）
  static List<String> _getDayunShensha(String dayunGanzhi, BaziResult bazi) {
    final shensha = <String>[];
    
    // 亡神（以年支为准）
    final nianZhi = bazi.dizhi[0];
    final wangshenZhi = _getWangshen(nianZhi);
    if (dayunGanzhi.contains(wangshenZhi)) {
      shensha.add('亡神');
    }
    
    // 劫煞
    final jieshaZhi = _getJiesha(nianZhi);
    if (dayunGanzhi.contains(jieshaZhi)) {
      shensha.add('劫煞');
    }
    
    return shensha;
  }

  /// 获取流年神煞
  static List<String> _getLiunianShensha(String liunianGanzhi, BaziResult bazi) {
    final shensha = <String>[];
    
    // 太岁：流年地支
    final liunianZhi = liunianGanzhi[1];
    shensha.add('太岁');
    
    // 驿马（根据年支）
    final nianZhi = bazi.dizhi[0];
    final yimaZhi = _getYima(nianZhi);
    if (liunianZhi == yimaZhi) {
      shensha.add('驿马');
    }
    
    return shensha;
  }

  /// 获取亡神地支
  static String _getWangshen(String nianZhi) {
    const map = {
      '子': '亥', '丑': '申', '寅': '巳', '卯': '寅',
      '辰': '亥', '巳': '申', '午': '巳', '未': '寅',
      '申': '亥', '酉': '申', '戌': '巳', '亥': '寅',
    };
    return map[nianZhi] ?? '';
  }

  /// 获取劫煞地支
  static String _getJiesha(String nianZhi) {
    const map = {
      '子': '巳', '丑': '寅', '寅': '申', '卯': '巳',
      '辰': '寅', '巳': '申', '午': '巳', '未': '寅',
      '申': '申', '酉': '巳', '戌': '寅', '亥': '申',
    };
    return map[nianZhi] ?? '';
  }

  /// 获取驿马地支
  static String _getYima(String nianZhi) {
    const map = {
      '子': '寅', '丑': '申', '寅': '巳', '卯': '亥',
      '辰': '寅', '巳': '申', '午': '亥', '未': '寅',
      '申': '寅', '酉': '申', '戌': '巳', '亥': '亥',
    };
    return map[nianZhi] ?? '';
  }
}
