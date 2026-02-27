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

  /// 获取天干（0-9）
  static String getTiangan(int index) {
    const tiangan = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
    return tiangan[index % 10];
  }

  /// 获取地支（0-11）
  static String getDizhi(int index) {
    const dizhi = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];
    return dizhi[index % 12];
  }

  /// 从天干地支获取索引
  static int getIndex(String gan, String zhi) {
    const tiangan = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
    const dizhi = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];
    
    final ganIndex = tiangan.indexOf(gan);
    final zhiIndex = dizhi.indexOf(zhi);
    
    if (ganIndex == -1 || zhiIndex == -1) return -1;
    
    // 六十甲子中，天干和地支的索引差是固定的
    // 甲子 = 0，索引 = 天干索引 * 12 - 地支索引（取模60）
    int index = (ganIndex * 12 - zhiIndex) % 60;
    if (index < 0) index += 60;
    return index;
  }

  /// 根据索引获取干支
  static String getGanzhi(int index) {
    return ganzhi[index % 60];
  }
}
