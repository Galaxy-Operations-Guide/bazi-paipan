/// 十神表
/// 日干为基准，其他天干与日干的关系
class Shishen {
  /// 十神顺序：比肩、劫财、食神、伤官、偏财、正财、七杀、正官、偏印、正印
  /// 十神名称
  static const List<String> names = [
    '比肩', '劫财', '食神', '伤官', '偏财', '正财', '七杀', '正官', '偏印', '正印'
  ];

  /// 十神索引（用于查找）
  static const Map<String, int> nameIndex = {
    '比肩': 0, '劫财': 1, '食神': 2, '伤官': 3,
    '偏财': 4, '正财': 5, '七杀': 6, '正官': 7,
    '偏印': 8, '正印': 9,
  };

  /// 十神对应的阴阳属性
  static const Map<String, String> yinyang = {
    '比肩': '阳', '劫财': '阴', '食神': '阴', '伤官': '阳',
    '偏财': '阴', '正财': '阳', '七杀': '阴', '正官': '阳',
    '偏印': '阴', '正印': '阳',
  };

  /// 十神五行属性
  static const Map<String, String> wuxing = {
    '比肩': '木', '劫财': '木', '食神': '火', '伤官': '火',
    '偏财': '土', '正财': '土', '七杀': '金', '正官': '金',
    '偏印': '水', '正印': '水',
  };

  /// 日干对应的十神天干表
  /// 每个日干对应10个天干的十神关系
  /// 顺序：甲乙丙丁戊己庚辛壬癸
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

  /// 根据日干和天干获取十神名称
  static String getShishen(String riGan, String tianGan) {
    final list = riGanShiShen[riGan];
    if (list == null) return '';
    
    const tiangan = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
    final index = tiangan.indexOf(tianGan);
    if (index == -1) return '';
    
    return list[index];
  }

  /// 根据十神名称获取其吉凶属性
  static bool isJixiong(String shishen) {
    const jixiong = {
      '比肩': true, '劫财': false, '食神': true, '伤官': false,
      '偏财': true, '正财': true, '七杀': false, '正官': true,
      '偏印': false, '正印': true,
    };
    return jixiong[shishen] ?? false;
  }

  /// 获取十神的颜色（用于UI展示）
  static int getColor(String shishen) {
    const colors = {
      '比肩': 0xFF4A90D9,   // 蓝
      '劫财': 0xFF5BA3F5,   // 浅蓝
      '食神': 0xFF7ED321,   // 绿
      '伤官': 0xFFF5A623,   // 橙
      '偏财': 0xFFF8E71C,   // 黄
      '正财': 0xFFB8E986,   // 浅绿
      '七杀': 0xFFD0021B,   // 红
      '正官': 0xFF9013FE,   // 紫
      '偏印': 0xFFBD10E0,   // 紫红
      '正印': 0xFF4A148C,   // 深紫
    };
    return colors[shishen] ?? 0xFF000000;
  }
}
