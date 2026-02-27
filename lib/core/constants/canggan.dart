/// 地支藏干表
/// 每个地支可能藏有本气、中气、余气
class Canggan {
  /// 地支藏干映射表
  /// 格式：地支 -> [本气, 中气, 余气]（可能不足3个）
  static const Map<String, List<String>> cangganMap = {
    '子': ['癸'],           // 子水
    '丑': ['己', '癸', '辛'], // 丑土
    '寅': ['甲', '丙', '戊'], // 寅木
    '卯': ['乙'],           // 卯木
    '辰': ['戊', '乙', '癸'], // 辰土
    '巳': ['丙', '庚', '戊'], // 巳火
    '午': ['丁', '己'],     // 午火
    '未': ['己', '丁', '乙'], // 未土
    '申': ['庚', '壬', '戊'], // 申金
    '酉': ['辛'],           // 酉金
    '戌': ['戊', '辛', '丁'], // 戌土
    '亥': ['壬', '甲'],     // 亥水
  };

  /// 获取指定地支的藏干
  static List<String> getCanggan(String dizhi) {
    return cangganMap[dizhi] ?? [];
  }

  /// 获取本气（第一个藏干）
  static String getBenqi(String dizhi) {
    final list = cangganMap[dizhi];
    return list != null && list.isNotEmpty ? list[0] : '';
  }

  /// 获取中气（第二个藏干）
  static String getZhongqi(String dizhi) {
    final list = cangganMap[dizhi];
    return list != null && list.length > 1 ? list[1] : '';
  }

  /// 获取余气（第三个藏干）
  static String getYuqi(String dizhi) {
    final list = cangganMap[dizhi];
    return list != null && list.length > 2 ? list[2] : '';
  }

  /// 获取所有地支的藏干（用于批量查询）
  static Map<String, List<String>> getAllCanggan() {
    return Map.from(cangganMap);
  }
}
