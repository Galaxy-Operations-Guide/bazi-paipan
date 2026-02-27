/// 六十甲子表
/// 按顺序排列，从甲子开始，每60年一循环
class Jiazi {
  static const List<String> ganzhi = [
    '甲子', '乙丑', '丙寅', '丁卯', '戊辰', '己巳',
    '庚午', '辛未', '壬申', '癸酉',
    '甲戌', '乙亥', '丙子', '丁丑', '戊寅', '己卯',
    '庚辰', '辛巳', '壬午', '癸未',
    '甲申', '乙酉', '丙戌', '丁亥', '戊子', '己丑',
    '庚寅', '辛卯', '壬辰', '癸巳',
    '甲午', '乙未', '丙申', '丁酉', '戊戌', '己亥',
    '庚子', '辛丑', '壬寅', '癸卯',
    '甲辰', '乙巳', '丙午', '丁未', '戊申', '己酉',
    '庚戌', '辛亥', '壬子', '癸丑',
    '甲寅', '乙卯', '丙辰', '丁巳', '戊午', '己未',
    '庚申', '辛酉', '壬戌', '癸亥',
  ];

  static const List<String> tiangan = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
  static const List<String> dizhi = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];

  /// 获取天干（0-9）
  static String getTiangan(int index) {
    return tiangan[index % 10];
  }

  /// 获取地支（0-11）
  static String getDizhi(int index) {
    return dizhi[index % 12];
  }

  /// 从天干地支获取索引
  static int getIndex(String gan, String zhi) {
    final ganIndex = tiangan.indexOf(gan);
    final zhiIndex = dizhi.indexOf(zhi);
    
    if (ganIndex == -1 || zhiIndex == -1) return -1;
    
    int index = (ganIndex * 12 - zhiIndex) % 60;
    if (index < 0) index += 60;
    return index;
  }

  /// 根据索引获取干支
  static String getGanzhi(int index) {
    return ganzhi[index % 60];
  }
}

/// 地支藏干表
class Canggan {
  static const Map<String, List<String>> cangganMap = {
    '子': ['癸'],
    '丑': ['己', '癸', '辛'],
    '寅': ['甲', '丙', '戊'],
    '卯': ['乙'],
    '辰': ['戊', '乙', '癸'],
    '巳': ['丙', '庚', '戊'],
    '午': ['丁', '己'],
    '未': ['己', '丁', '乙'],
    '申': ['庚', '壬', '戊'],
    '酉': ['辛'],
    '戌': ['戊', '辛', '丁'],
    '亥': ['壬', '甲'],
  };

  static List<String> getCanggan(String dizhi) {
    return cangganMap[dizhi] ?? [];
  }

  static String getBenqi(String dizhi) {
    final list = cangganMap[dizhi];
    return list != null && list.isNotEmpty ? list[0] : '';
  }
}

/// 纳音五行表
class Nayin {
  static const Map<String, String> nayinMap = {
    '甲子': '海中金', '乙丑': '海中金',
    '丙寅': '炉中火', '丁卯': '炉中火',
    '戊辰': '大林木', '己巳': '大林木',
    '庚午': '路旁土', '辛未': '路旁土',
    '壬申': '剑锋金', '癸酉': '剑锋金',
    '甲戌': '山头火', '乙亥': '山头火',
    '丙子': '涧下水', '丁丑': '涧下水',
    '戊寅': '城头土', '己卯': '城头土',
    '庚辰': '白蜡金', '辛巳': '白蜡金',
    '壬午': '杨柳木', '癸未': '杨柳木',
    '甲申': '井泉水', '乙酉': '井泉水',
    '丙戌': '屋上土', '丁亥': '屋上土',
    '戊子': '霹雳火', '己丑': '霹雳火',
    '庚寅': '松柏木', '辛卯': '松柏木',
    '壬辰': '长流水', '癸巳': '长流水',
    '甲午': '砂石金', '乙未': '砂石金',
    '丙申': '山下火', '丁酉': '山下火',
    '戊戌': '平地木', '己亥': '平地木',
    '庚子': '壁上土', '辛丑': '壁上土',
    '壬寅': '金箔金', '癸卯': '金箔金',
    '甲辰': '覆灯火', '乙巳': '覆灯火',
    '丙午': '天河水', '丁未': '天河水',
    '戊申': '大驿土', '己酉': '大驿土',
    '庚戌': '钗钏金', '辛亥': '钗钏金',
    '壬子': '桑柘木', '癸丑': '桑柘木',
    '甲寅': '大溪水', '乙卯': '大溪水',
    '丙辰': '砂石土', '丁巳': '砂石土',
    '戊午': '天上火', '己未': '天上火',
    '庚申': '石榴木', '辛酉': '石榴木',
    '壬戌': '大海水', '癸亥': '大海水',
  };

  static const Map<String, String> wuxingMap = {
    '海中金': '金', '炉中火': '火', '大林木': '木', '路旁土': '土', '剑锋金': '金',
    '山头火': '火', '涧下水': '水', '城头土': '土', '白蜡金': '金', '杨柳木': '木',
    '井泉水': '水', '屋上土': '土', '霹雳火': '火', '松柏木': '木', '长流水': '水',
    '砂石金': '金', '山下火': '火', '平地木': '木', '壁上土': '土', '金箔金': '金',
    '覆灯火': '火', '天河水': '水', '大驿土': '土', '钗钏金': '金', '桑柘木': '木',
    '大溪水': '水', '砂石土': '土', '天上火': '火', '石榴木': '木', '大海水': '水',
  };

  static String getNayin(String ganzhi) {
    return nayinMap[ganzhi] ?? '';
  }

  static String getWuxing(String nayin) {
    return wuxingMap[nayin] ?? '';
  }
}

/// 十神表
class Shishen {
  static const List<String> names = [
    '比肩', '劫财', '食神', '伤官', '偏财', '正财', '七杀', '正官', '偏印', '正印'
  ];

  static const Map<String, List<String>> riGanShiShen = {
    '甲': ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'],
    '乙': ['乙', '甲', '丁', '丙', '己', '戊', '辛', '庚', '癸', '壬'],
    '丙': ['丙', '丁', '戊', '己', '庚', '辛', '壬', '癸', '甲', '乙'],
    '丁': ['丁', '丙', '己', '戊', '辛', '庚', '癸', '壬', '乙', '甲'],
    '戊': ['戊', '己', '庚', '辛', '壬', '癸', '甲', '乙', '丙', '丁'],
    '己': ['己', '戊', '辛', '庚', '癸', '壬', '乙', '甲', '丁', '丙'],
    '庚': ['庚', '辛', '壬', '癸', '甲', '乙', '丙', '丁', '戊', '己'],
    '辛': ['辛', '庚', '癸', '壬', '乙', '甲', '丁', '丙', '己', '戊'],
    '壬': ['壬', '癸', '甲', '乙', '丙', '丁', '戊', '己', '庚', '辛'],
    '癸': ['癸', '壬', '乙', '甲', '丁', '丙', '己', '戊', '辛', '庚'],
  };

  static String getShishen(String riGan, String tianGan) {
    final list = riGanShiShen[riGan];
    if (list == null) return '';
    
    final index = Jiazi.tiangan.indexOf(tianGan);
    if (index == -1) return '';
    
    return list[index];
  }
}

/// 空亡表
class Kongwang {
  static const Map<String, List<String>> kongwangMap = {
    '甲子': ['申', '酉'], '甲丑': ['酉', '戌'], '甲寅': ['戌', '亥'], '甲卯': ['亥', '子'],
    '甲辰': ['子', '丑'], '甲巳': ['丑', '寅'], '甲午': ['寅', '卯'], '甲未': ['卯', '辰'],
    '甲申': ['辰', '巳'], '甲酉': ['巳', '午'], '甲戌': ['午', '未'], '甲亥': ['未', '申'],
    '乙子': ['申', '酉'], '乙丑': ['酉', '戌'], '乙寅': ['戌', '亥'], '乙卯': ['亥', '子'],
    '乙辰': ['子', '丑'], '乙巳': ['丑', '寅'], '乙午': ['寅', '卯'], '乙未': ['卯', '辰'],
    '乙申': ['辰', '巳'], '乙酉': ['巳', '午'], '乙戌': ['午', '未'], '乙亥': ['未', '申'],
    '丙子': ['申', '酉'], '丙丑': ['酉', '戌'], '丙寅': ['戌', '亥'], '丙卯': ['亥', '子'],
    '丙辰': ['子', '丑'], '丙巳': ['丑', '寅'], '丙午': ['寅', '卯'], '丙未': ['卯', '辰'],
    '丙申': ['辰', '巳'], '丙酉': ['巳', '午'], '丙戌': ['午', '未'], '丙亥': ['未', '申'],
    '丁子': ['申', '酉'], '丁丑': ['酉', '戌'], '丁寅': ['戌', '亥'], '丁卯': ['亥', '子'],
    '丁辰': ['子', '丑'], '丁巳': ['丑', '寅'], '丁午': ['寅', '卯'], '丁未': ['卯', '辰'],
    '丁申': ['辰', '巳'], '丁酉': ['巳', '午'], '丁戌': ['午', '未'], '丁亥': ['未', '申'],
    '戊子': ['申', '酉'], '戊丑': ['酉', '戌'], '戊寅': ['戌', '亥'], '戊卯': ['亥', '子'],
    '戊辰': ['子', '丑'], '戊巳': ['丑', '寅'], '戊午': ['寅', '卯'], '戊未': ['卯', '辰'],
    '戊申': ['辰', '巳'], '戊酉': ['巳', '午'], '戊戌': ['午', '未'], '戊亥': ['未', '申'],
    '己子': ['申', '酉'], '己丑': ['酉', '戌'], '己寅': ['戌', '亥'], '己卯': ['亥', '子'],
    '己辰': ['子', '丑'], '己巳': ['丑', '寅'], '己午': ['寅', '卯'], '己未': ['卯', '辰'],
    '己申': ['辰', '巳'], '己酉': ['巳', '午'], '己戌': ['午', '未'], '己亥': ['未', '申'],
    '庚子': ['申', '酉'], '庚丑': ['酉', '戌'], '庚寅': ['戌', '亥'], '庚卯': ['亥', '子'],
    '庚辰': ['子', '丑'], '庚巳': ['丑', '寅'], '庚午': ['寅', '卯'], '庚未': ['卯', '辰'],
    '庚申': ['辰', '巳'], '庚酉': ['巳', '午'], '庚戌': ['午', '未'], '庚亥': ['未', '申'],
    '辛子': ['申', '酉'], '辛丑': ['酉', '戌'], '辛寅': ['戌', '亥'], '辛卯': ['亥', '子'],
    '辛辰': ['子', '丑'], '辛巳': ['丑', '寅'], '辛午': ['寅', '卯'], '辛未': ['卯', '辰'],
    '辛申': ['辰', '巳'], '辛酉': ['巳', '午'], '辛戌': ['午', '未'], '辛亥': ['未', '申'],
    '壬子': ['申', '酉'], '壬丑': ['酉', '戌'], '壬寅': ['戌', '亥'], '壬卯': ['亥', '子'],
    '壬辰': ['子', '丑'], '壬巳': ['丑', '寅'], '壬午': ['寅', '卯'], '壬未': ['卯', '辰'],
    '壬申': ['辰', '巳'], '壬酉': ['巳', '午'], '壬戌': ['午', '未'], '壬亥': ['未', '申'],
    '癸子': ['申', '酉'], '癸丑': ['酉', '戌'], '癸寅': ['戌', '亥'], '癸卯': ['亥', '子'],
    '癸辰': ['子', '丑'], '癸巳': ['丑', '寅'], '癸午': ['寅', '卯'], '癸未': ['卯', '辰'],
    '癸申': ['辰', '巳'], '癸酉': ['巳', '午'], '癸戌': ['午', '未'], '癸亥': ['未', '申'],
  };

  static List<String> getKongwang(String ganzhi) {
    return kongwangMap[ganzhi] ?? [];
  }
}

/// 出生信息输入
class BirthInput {
  final int year;
  final int month;
  final int day;
  final int hour;
  final int minute;
  final String gender;
  final bool isSolarTerm;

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
  final String yearZhu;
  final String monthZhu;
  final String dayZhu;
  final String hourZhu;
  final List<String> tiangan;
  final List<String> dizhi;
  final String riGan;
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

  List<String> get siZhu => [yearZhu, monthZhu, dayZhu, hourZhu];
}

/// 八字排盘计算器
class BaziCalculator {
  static final DateTime _baseDate = DateTime(1900, 1, 1);
  static const int _baseDayZhuIndex = 37;

  static BaziResult calculate(BirthInput input) {
    final dayZhuIndex = _calculateDayZhuIndex(input.year, input.month, input.day);
    final dayZhu = Jiazi.getGanzhi(dayZhuIndex);
    final yearZhuIndex = _calculateYearZhuIndex(input.year, dayZhuIndex);
    final yearZhu = Jiazi.getGanzhi(yearZhuIndex);
    final monthZhu = _calculateMonthZhu(input.year, input.month, dayZhu);
    final hourZhu = _calculateHourZhu(input.hour, input.minute, dayZhu);
    
    final tiangan = [yearZhu[0], monthZhu[0], dayZhu[0], hourZhu[0]];
    final dizhi = [yearZhu[1], monthZhu[1], dayZhu[1], hourZhu[1]];
    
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

  static int _calculateDayZhuIndex(int year, int month, int day) {
    final birthDate = DateTime(year, month, day);
    final daysDiff = birthDate.difference(_baseDate).inDays;
    return (_baseDayZhuIndex + daysDiff) % 60;
  }

  static int _calculateYearZhuIndex(int year, int dayZhuIndex) {
    final baseYear = 1984;
    final yearDiff = year - baseYear;
    final riGanIndex = dayZhuIndex % 10;
    final yearGanIndex = (riGanIndex * 2 + yearDiff) % 10;
    final yearZhiIndex = (yearGanIndex + yearDiff) % 12;
    return yearGanIndex * 12 + (yearZhiIndex - yearGanIndex);
  }

  static String _calculateMonthZhu(int year, int month, String dayZhu) {
    final monthZhi = Jiazi.dizhi[(month - 1 + 2) % 12];
    final riGanIndex = Jiazi.tiangan.indexOf(dayZhu[0]);
    final monthGanIndex = (riGanIndex * 2 + month) % 10;
    final monthGan = Jiazi.tiangan[monthGanIndex];
    return monthGan + monthZhi;
  }

  static String _calculateHourZhu(int hour, int minute, String dayZhu) {
    int shiZhiIndex;
    if (hour == 23) {
      shiZhiIndex = 0;
    } else {
      shiZhiIndex = (hour + 1) ~/ 2 % 12;
    }
    final hourZhi = Jiazi.dizhi[shiZhiIndex];
    final riGanIndex = Jiazi.tiangan.indexOf(dayZhu[0]);
    final hourGanIndex = (riGanIndex * 2 + shiZhiIndex) % 10;
    final hourGan = Jiazi.tiangan[hourGanIndex];
    return hourGan + hourZhi;
  }

  static List<String> getZhuXing(BaziResult bazi) {
    return bazi.tiangan.map((gan) => Shishen.getShishen(bazi.riGan, gan)).toList();
  }

  static Map<String, List<String>> getFuXing(BaziResult bazi) {
    final result = <String, List<String>>{};
    for (final zhi in bazi.dizhi) {
      final cangganList = Canggan.getCanggan(zhi);
      result[zhi] = cangganList.map((gan) => Shishen.getShishen(bazi.riGan, gan)).toList();
    }
    return result;
  }

  static Map<String, String> getNayin(BaziResult bazi) {
    return {
      '年': Nayin.getNayin(bazi.yearZhu),
      '月': Nayin.getNayin(bazi.monthZhu),
      '日': Nayin.getNayin(bazi.dayZhu),
      '时': Nayin.getNayin(bazi.hourZhu),
    };
  }

  static Map<String, List<String>> getKongwang(BaziResult bazi) {
    return {
      '年': Kongwang.getKongwang(bazi.yearZhu),
      '月': Kongwang.getKongwang(bazi.monthZhu),
      '日': Kongwang.getKongwang(bazi.dayZhu),
      '时': Kongwang.getKongwang(bazi.hourZhu),
    };
  }

  static Map<String, List<String>> getCanggan(BaziResult bazi) {
    final result = <String, List<String>>{};
    for (final zhi in bazi.dizhi) {
      result[zhi] = Canggan.getCanggan(zhi);
    }
    return result;
  }

  static Map<String, String> getZiZuo(BaziResult bazi) {
    final riZhi = bazi.dizhi[2];
    final benQi = Canggan.getBenqi(riZhi);
    return {
      '支': riZhi,
      '本气': Nayin.getWuxing(Nayin.getNayin(bazi.dayZhu)) + benQi,
      '十神': Shishen.getShishen(bazi.riGan, benQi),
    };
  }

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

/// 大运信息
class Dayun {
  final int index;
  final String age;
  final String ganzhi;
  final List<String> shensha;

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
  static List<Dayun> calculateDayun(BaziResult bazi, int currentYear) {
    final gender = bazi.gender;
    final riGan = bazi.riGan;
    final monthZhu = bazi.monthZhu;
    
    final riGanIndex = Jiazi.tiangan.indexOf(riGan);
    final isYangGan = riGanIndex % 2 == 0;
    
    final isShun = (gender == '男' && isYangGan) || (gender == '女' && !isYangGan);
    
    final monthZhuIndex = Jiazi.ganzhi.indexOf(monthZhu);
    final dayunList = <Dayun>[];
    
    for (int i = 1; i <= 8; i++) {
      int dayunIndex;
      if (isShun) {
        dayunIndex = (monthZhuIndex + i) % 60;
      } else {
        dayunIndex = (monthZhuIndex - i) % 60;
        if (dayunIndex < 0) dayunIndex += 60;
      }
      
      final dayunGanzhi = Jiazi.getGanzhi(dayunIndex);
      final startAge = i * 10 - 9;
      final endAge = i * 10;
      
      dayunList.add(Dayun(
        index: i,
        age: '$startAge-$endAge岁',
        ganzhi: dayunGanzhi,
        shensha: _getDayunShensha(dayunGanzhi, bazi),
      ));
    }
    
    return dayunList;
  }

  static Map<int, Liunian> calculateLiunian(BaziResult bazi, int startYear, int endYear) {
    final result = <int, Liunian>{};
    final dayZhuIndex = Jiazi.ganzhi.indexOf(bazi.dayZhu);
    
    for (int year = startYear; year <= endYear; year++) {
      final yearDiff = year - 2024;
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

  static List<String> _getDayunShensha(String dayunGanzhi, BaziResult bazi) {
    final shensha = <String>[];
    final nianZhi = bazi.dizhi[0];
    final wangshenZhi = _getWangshen(nianZhi);
    if (dayunGanzhi.contains(wangshenZhi)) shensha.add('亡神');
    final jieshaZhi = _getJiesha(nianZhi);
    if (dayunGanzhi.contains(jieshaZhi)) shensha.add('劫煞');
    return shensha;
  }

  static List<String> _getLiunianShensha(String liunianGanzhi, BaziResult bazi) {
    final shensha = <String>[];
    final liunianZhi = liunianGanzhi[1];
    shensha.add('太岁');
    final nianZhi = bazi.dizhi[0];
    final yimaZhi = _getYima(nianZhi);
    if (liunianZhi == yimaZhi) shensha.add('驿马');
    return shensha;
  }

  static String _getWangshen(String nianZhi) {
    const map = {'子': '亥', '丑': '申', '寅': '巳', '卯': '寅', '辰': '亥', '巳': '申', '午': '巳', '未': '寅', '申': '亥', '酉': '申', '戌': '巳', '亥': '寅'};
    return map[nianZhi] ?? '';
  }

  static String _getJiesha(String nianZhi) {
    const map = {'子': '巳', '丑': '寅', '寅': '申', '卯': '巳', '辰': '寅', '巳': '申', '午': '巳', '未': '寅', '申': '申', '酉': '巳', '戌': '寅', '亥': '申'};
    return map[nianZhi] ?? '';
  }

  static String _getYima(String nianZhi) {
    const map = {'子': '寅', '丑': '申', '寅': '巳', '卯': '亥', '辰': '寅', '巳': '申', '午': '亥', '未': '寅', '申': '寅', '酉': '申', '戌': '巳', '亥': '亥'};
    return map[nianZhi] ?? '';
  }
}

void main() {
  print('=== 六十甲子测试 ===');
  print('甲子: ${Jiazi.getGanzhi(0)}');
  print('癸亥: ${Jiazi.getGanzhi(59)}');
  print('甲: ${Jiazi.getTiangan(0)}');
  print('子: ${Jiazi.getDizhi(0)}');
  print('甲子的索引: ${Jiazi.getIndex("甲", "子")}');
  
  print('\n=== 地支藏干测试 ===');
  print('子: ${Canggan.getCanggan("子")}');
  print('寅: ${Canggan.getCanggan("寅")}');
  print('本气-寅: ${Canggan.getBenqi("寅")}');
  
  print('\n=== 纳音五行测试 ===');
  print('甲子: ${Nayin.getNayin("甲子")}');
  print('戊子: ${Nayin.getNayin("戊子")}');
  print('海中金五行: ${Nayin.getWuxing("海中金")}');
  
  print('\n=== 十神测试 ===');
  print('日干甲, 天干甲: ${Shishen.getShishen("甲", "甲")}');
  print('日干甲, 天干庚: ${Shishen.getShishen("甲", "庚")}');
  print('日干甲, 天干壬: ${Shishen.getShishen("甲", "壬")}');
  
  print('\n=== 空亡测试 ===');
  print('甲子空亡: ${Kongwang.getKongwang("甲子")}');
  
  print('\n=== 八字排盘测试 ===');
  final input = BirthInput(
    year: 1998,
    month: 8,
    day: 9,
    hour: 4,
    minute: 30,
    gender: '男',
  );
  
  final result = BaziCalculator.calculate(input);
  print('出生: 1998-08-09 04:30 男');
  print('八字: ${result.yearZhu} ${result.monthZhu} ${result.dayZhu} ${result.hourZhu}');
  print('天干: ${result.tiangan}');
  print('地支: ${result.dizhi}');
  print('日干: ${result.riGan}');
  
  final zhuxing = BaziCalculator.getZhuXing(result);
  print('十神: $zhuxing');
  
  final nayin = BaziCalculator.getNayin(result);
  print('纳音: $nayin');
  
  final kongwang = BaziCalculator.getKongwang(result);
  print('空亡: $kongwang');
  
  final canggan = BaziCalculator.getCanggan(result);
  print('藏干: $canggan');
  
  final zizuo = BaziCalculator.getZiZuo(result);
  print('日支本气: $zizuo');
  
  print('\n=== 大运计算测试 ===');
  final dayun = DayunCalculator.calculateDayun(result, 2026);
  for (final d in dayun) {
    print('${d.age}: ${d.ganzhi} ${d.shensha}');
  }
  
  print('\n=== 流年计算测试 ===');
  final liunian = DayunCalculator.calculateLiunian(result, 2024, 2030);
  liunian.forEach((year, data) {
    print('$year: ${data.ganzhi} ${data.shensha}');
  });
  
  print('\n=== 完整结果 ===');
  final formatted = BaziCalculator.formatResult(result);
  print('四柱: ${formatted["year"]} ${formatted["month"]} ${formatted["day"]} ${formatted["hour"]}');
  print('十神: ${formatted["zhuxing"]}');
  print('纳音: ${formatted["nayin"]}');
  print('空亡: ${formatted["kongwang"]}');
}
