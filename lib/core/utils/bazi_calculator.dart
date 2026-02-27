/// 八字排盘核心算法
library;

import 'package:intl/intl.dart';

import '../constants/jiazi.dart';
import '../constants/canggan.dart';
import '../constants/nayin.dart';
import '../constants/shishen.dart';
import '../constants/kongwang.dart';

/// 出生信息输入
class BirthInput {
  final int year;
  final int month;
  final int day;
  final int hour;
  final int minute;
  final String gender; // '男' or '女'
  final bool isSolarTerm; // 是否使用真太阳时

  const BirthInput({
    required this.year,
    required this.month,
    required this.day,
    required this.hour,
    required this.minute,
    required this.gender,
    this.isSolarTerm = false,
  });
}

/// 八字结果
class BaziResult {
  /// 四柱
  final String yearZhu;   // 年柱
  final String monthZhu;  // 月柱
  final String dayZhu;    // 日柱
  final String hourZhu;   // 时柱

  /// 天干
  final List<String> tiangan; // [年干, 月干, 日干, 时干]
  
  /// 地支
  final List<String> dizhi;   // [年支, 月支, 日支, 时支]
  
  /// 日干（用于十神计算）
  final String riGan;
  
  /// 性别
  final String gender;

  const BaziResult({
    required this.yearZhu,
    required this.monthZhu,
    required this.dayZhu,
    required this.hourZhu,
    required this.tiangan,
    required this.dizhi,
    required this.riGan,
    required this.gender,
  });

  /// 获取四柱列表
  List<String> get siZhu => [yearZhu, monthZhu, dayZhu, hourZhu];
}

/// 八字排盘计算器
class BaziCalculator {
  /// 基准日期：1900年1月1日（庚子年）
  static final DateTime _baseDate = DateTime(1900, 1, 1);
  
  /// 基准日期的日柱索引（庚子 = 37）
  static const int _baseDayZhuIndex = 37;

  /// 计算八字
  static BaziResult calculate(BirthInput input) {
    // 1. 计算日柱（核心）
    final dayZhuIndex = _calculateDayZhuIndex(
      input.year, input.month, input.day
    );
    final dayZhu = Jiazi.getGanzhi(dayZhuIndex);
    
    // 2. 计算年柱
    final yearZhuIndex = _calculateYearZhuIndex(input.year, dayZhuIndex);
    final yearZhu = Jiazi.getGanzhi(yearZhuIndex);
    
    // 3. 计算月柱
    final monthZhu = _calculateMonthZhu(input.year, input.month, dayZhu);
    
    // 4. 计算时柱
    final hourZhu = _calculateHourZhu(input.hour, input.minute, dayZhu);
    
    // 提取天干地支
    final tiangan = [
      yearZhu[0], monthZhu[0], dayZhu[0], hourZhu[0]
    ];
    final dizhi = [
      yearZhu[1], monthZhu[1], dayZhu[1], hourZhu[1]
    ];
    
    return BaziResult(
      yearZhu: yearZhu,
      monthZhu: monthZhu,
      dayZhu: dayZhu,
      hourZhu: hourZhu,
      tiangan: tiangan,
      dizhi: dizhi,
      riGan: dayZhu[0],
      gender: input.gender,
    );
  }

  /// 计算日柱索引
  /// 使用蔡勒公式改进版
  static int _calculateDayZhuIndex(int year, int month, int day) {
    // 计算出生日期到基准日期的天数差
    final birthDate = DateTime(year, month, day);
    final daysDiff = birthDate.difference(_baseDate).inDays;
    
    // 日柱索引 = 基准索引 + 天数差（取模60）
    return (_baseDayZhuIndex + daysDiff) % 60;
  }

  /// 计算年柱索引
  /// 年柱以立春为分界
  static int _calculateYearZhuIndex(int year, int dayZhuIndex) {
    // 年柱索引与日柱索引的关系：
    // 年柱 = 日柱对应的天干 + 地支（需考虑年份）
    // 简化计算：使用年份直接推算
    // 1984年是甲子年，索引0
    
    // 计算年份对应的甲子索引
    // 1984年开始，每60年一循环
    final baseYear = 1984;
    final yearDiff = year - baseYear;
    final yearIndex = yearDiff % 60;
    
    // 返回年柱索引（根据日柱的天干来推算）
    // 年干 = (日干索引 * 2 + 年份偏移) % 10
    final riGanIndex = dayZhuIndex % 10;
    final yearGanIndex = (riGanIndex * 2 + yearDiff) % 10;
    
    // 年支 = (年干索引 + 年份偏移) % 12（简化）
    final yearZhiIndex = (yearGanIndex + yearDiff) % 12;
    
    return yearGanIndex * 12 + (yearZhiIndex - yearGanIndex);
  }

  /// 计算月柱
  /// 月柱以节气为分界，这里使用简化算法
  static String _calculateMonthZhu(int year, int month, String dayZhu) {
    // 简化：使用月令
    // 月令地支：正月寅，二月卯，三月辰，四月巳...
    final monthZhi = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'][(month - 1 + 2) % 12];
    
    // 根据日干计算月干
    // 年干 = 日干索引 * 2 + 月份
    final riGanIndex = '甲乙丙丁戊己庚辛壬癸'.indexOf(dayZhu[0]);
    final monthGanIndex = (riGanIndex * 2 + month) % 10;
    final monthGan = '甲乙丙丁戊己庚辛壬癸'[monthGanIndex];
    
    return monthGan + monthZhi;
  }

  /// 计算时柱
  /// 时柱以2小时为一个时辰
  static String _calculateHourZhu(int hour, int minute, String dayZhu) {
    // 时支计算
    // 子时(23:00-01:00)，丑时(01:00-03:00)...
    // 简化：使用 hour + 1 // 2
    int shiZhiIndex;
    if (hour == 23) {
      shiZhiIndex = 0; // 子时
    } else {
      shiZhiIndex = (hour + 1) ~/ 2 % 12;
    }
    final hourZhi = '子丑寅卯辰巳午未申酉戌亥'[shiZhiIndex];
    
    // 时干计算
    // 日干 * 2 + 时支
    final riGanIndex = '甲乙丙丁戊己庚辛壬癸'.indexOf(dayZhu[0]);
    final hourGanIndex = (riGanIndex * 2 + shiZhiIndex) % 10;
    final hourGan = '甲乙丙丁戊己庚辛壬癸'[hourGanIndex];
    
    return hourGan + hourZhi;
  }

  /// 获取十神（天干透出）
  static List<String> getZhuXing(BaziResult bazi) {
    return bazi.tiangan.map((gan) {
      return Shishen.getShishen(bazi.riGan, gan);
    }).toList();
  }

  /// 获取副神（地支所藏）
  static Map<String, List<String>> getFuXing(BaziResult bazi) {
    final result = <String, List<String>>{};
    for (final zhi in bazi.dizhi) {
      final cangganList = Canggan.getCanggan(zhi);
      result[zhi] = cangganList.map((gan) {
        return Shishen.getShishen(bazi.riGan, gan);
      }).toList();
    }
    return result;
  }

  /// 获取纳音五行
  static Map<String, String> getNayin(BaziResult bazi) {
    return {
      '年': Nayin.getNayin(bazi.yearZhu),
      '月': Nayin.getNayin(bazi.monthZhu),
      '日': Nayin.getNayin(bazi.dayZhu),
      '时': Nayin.getNayin(bazi.hourZhu),
    };
  }

  /// 获取空亡
  static Map<String, List<String>> getKongwang(BaziResult bazi) {
    return {
      '年': Kongwang.getKongwang(bazi.yearZhu),
      '月': Kongwang.getKongwang(bazi.monthZhu),
      '日': Kongwang.getKongwang(bazi.dayZhu),
      '时': Kongwang.getKongwang(bazi.hourZhu),
    };
  }

  /// 获取地支藏干
  static Map<String, List<String>> getCanggan(BaziResult bazi) {
    final result = <String, List<String>>{};
    for (final zhi in bazi.dizhi) {
      result[zhi] = Canggan.getCanggan(zhi);
    }
    return result;
  }

  /// 获取日支本气
  static Map<String, String> getZiZuo(BaziResult bazi) {
    final riZhi = bazi.dizhi[2]; // 日支
    final benQi = Canggan.getBenqi(riZhi);
    return {
      '支': riZhi,
      '本气': Nayin.getWuxing(Nayin.getNayin(bazi.dayZhu)) + benQi,
      '十神': Shishen.getShishen(bazi.riGan, benQi),
    };
  }

  /// 格式化输出
  static Map<String, dynamic> formatResult(BaziResult bazi) {
    return {
      'year': bazi.yearZhu,
      'month': bazi.monthZhu,
      'day': bazi.dayZhu,
      'hour': bazi.hourZhu,
      'tiangan': bazi.tiangan,
      'dizhi': bazi.dizhi,
      'zhuxing': getZhuXing(bazi),
      'fuxing': getFuXing(bazi),
      'nayin': getNayin(bazi),
      'kongwang': getKongwang(bazi),
      'canggan': getCanggan(bazi),
      'zizuo': getZiZuo(bazi),
    };
  }
}
