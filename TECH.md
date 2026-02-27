# 八字排盘软件 - 技术方案

> 版本：v1.0
> 日期：2026-02-27

---

## 1. 技术选型

### 1.1 前端

| 方案 | 优点 | 缺点 | 推荐 |
|------|------|------|------|
| **Flutter** | 性能好、UI漂亮、一套代码跨平台 | 生态稍弱 | ⭐ 首选 |
| React Native | 生态好、热更新 | 性能一般 | ⭐ |
| Swift 原生 | 性能最强 | 只能做iOS、开发慢 | 后续 |

**推荐：Flutter**

### 1.2 数据存储

| 方案 | 场景 | 推荐 |
|------|------|------|
| **SQLite (sqflite)** | 本地结构化数据 | ⭐ |
| **Hive** | 轻量NoSQL | ⭐ |
| **Isar** | 高性能本地DB | ⭐ |
| **文件存储** | 简单JSON | 备选 |

**推荐：Hive + SQLite（组合使用）**

### 1.3 核心算法

- **方案A**：纯Dart实现（推荐）
  - 优点：离线、无需后端、跨平台
  - 缺点：算法实现需自行编写

- **方案B**：Flutter Plugin
  - 优点：原生性能
  - 缺点：开发复杂

**推荐：纯Dart实现，封装为独立算法库**

---

## 2. 核心算法模块

### 2.1 八字排盘算法

```dart
// 核心输入
class BirthInput {
  final int year;      // 1998
  final int month;     // 8
  final int day;       // 9
  final int hour;      // 4
  final int minute;    // 30
  final String gender; // '男'/'女'
  final bool isSolarTerm; // 是否用真太阳时
}

// 核心输出
class BaziResult {
  final String year;   // 戊寅
  final String month;  // 庚申
  final String day;    // 戊子
  final String hour;   // 甲寅
}
```

### 2.2 算法依赖数据

```dart
// 1. 六十甲子表
const jiazi = [
  '甲子', '乙丑', '丙寅', '丁卯', '戊辰', '己巳',
  '庚午', '辛未', '壬申', '癸酉', '甲戌', '乙亥',
  // ... 循环
];

// 2. 地支藏干表
const canggan = {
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
  '亥': ['壬', '甲']
};

// 3. 纳音五行表
const nayin = {
  '甲子': '海中金', '乙丑': '海中金', '丙寅': '炉中火', '丁卯': '炉中火',
  '戊辰': '大林木', '己巳': '大林木', '庚午': '路旁土', '辛未': '路旁土',
  '壬申': '剑锋金', '癸酉': '剑锋金', '甲戌': '山头火', '乙亥': '山头火',
  // ... 完整60个
};

// 4. 十神对应表
const shishen = {
  // 日干: [比肩, 劫财, 食神, 伤官, 偏财, 正财, 七杀, 正官, 偏印, 正印]
  '甲': ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'],
  '乙': ['乙', '甲', '丁', '丙', '己', '戊', '辛', '庚', '癸', '壬'],
  // ... 10天干
};

// 5. 空亡表
const kongwang = {
  '甲子': ['申', '酉'], '甲戌': ['申', '酉'], '甲申': ['午', '未'],
  '甲午': ['辰', '巳'], '甲辰': ['寅', '卯'], '甲寅': ['子', '丑'],
  // ... 完整60组
};

// 6. 神煞表（简化版）
const shensha = {
  '天乙贵人': { condition: '日干配地支' },
  '文昌': { condition: '日干配地支' },
  '驿马': { condition: '日支配年支' },
  // ... 完整规则库
};
```

---

## 3. 数据结构设计

### 3.1 数据模型

```dart
// 排盘记录
@HiveType(typeId: 0)
class BaziRecord extends HiveObject {
  @HiveField(0)
  late String id;
  
  @HiveField(1)
  late String name;
  
  @HiveField(2)
  late String birthDate;    // 1998-08-09
  
  @HiveField(3)
  late String birthTime;    // 04:30
  
  @HiveField(4)
  late String gender;       // 男/女
  
  @HiveField(5)
  late bool isSolarTerm;    // 是否真太阳时
  
  @HiveField(6)
  late Map<String, dynamic> result;  // JSON完整结果
  
  @HiveField(7)
  late int createdAt;
}

// 会员信息
@HiveType(typeId: 1)
class Membership extends HiveObject {
  @HiveField(0)
  late bool isVip;
  
  @HiveField(1)
  late int vipExpireAt;
  
  @HiveField(2)
  late int freeCount;       // 剩余免费次数
}
```

---

## 4. 页面与路由

### 4.1 页面结构

```
pages/
├── index/index          # 首页
│   ├── 立即排盘按钮
│   ├── 历史记录入口
│   └── 我的入口
│
├── bazi/form           # 排盘表单
│   ├── 姓名输入
│   ├── 日期选择器
│   ├── 时间选择器
│   ├── 性别选择
│   └── 真太阳时开关
│
├── bazi/result         # 结果展示
│   ├── 基础信息卡片
│   ├── 四柱展示
│   ├── 十神图谱
│   ├── 纳音五行
│   ├── 空亡
│   ├── 神煞列表
│   ├── 大运时间轴
│   └── 流年信息
│
├── history/index       # 历史记录
│   └── 记录列表
│
└── my/index           # 我的
    ├── 会员状态
    ├── 设置
    └── 关于
```

### 4.2 组件设计

```dart
// 核心组件
// lib/ui/widgets/
├── bazi_display.dart       # 八字展示组件
├── shishen_chart.dart     # 十神关系图
├── yun_chart.dart         # 大运流年图
├── shensha_list.dart      # 神煞列表
├── nayin_card.dart        # 纳音卡片
└── kong_wang_badge.dart  # 空亡标记
```

---

## 5. 核心函数实现

### 5.1 排盘主函数

```dart
BaziResult calculateBazi(BirthInput input) {
  // 1. 计算日柱（核心算法）
  final dayZhu = calculateDayZhu(input.year, input.month, input.day);

  // 2. 计算年柱
  final yearZhu = calculateYearZhu(input.year);

  // 3. 计算月柱（需节气）
  final monthZhu = calculateMonthZhu(input.year, input.month, input.day);

  // 4. 计算时柱
  final hourZhu = calculateHourZhu(input.hour, input.minute, dayZhu);

  return BaziResult(
    year: yearZhu,
    month: monthZhu,
    day: dayZhu,
    hour: hourZhu,
  );
}
```

### 5.2 大运计算

```dart
List<Dayun> calculateDayun(BaziResult bazi, String gender) {
  // 1. 确定起始年龄（根据起运规则）
  // 2. 推算10年一步大运
  // 3. 返回大运列表
}
```

---

## 6. MVP 开发计划

### Phase 1：核心算法（3天）
- [ ] 搭建Flutter项目
- [ ] 实现六十甲子计算
- [ ] 实现八字四柱计算
- [ ] 实现十神计算
- [ ] 实现纳音五行
- [ ] 实现空亡

### Phase 2：前端页面（5天）
- [ ] 首页
- [ ] 排盘表单
- [ ] 结果展示
- [ ] 历史记录

### Phase 3：存储与优化（2天）
- [ ] Hive/SQLite集成
- [ ] 本地存储
- [ ] 性能优化

### Phase 4：测试与发布（2天）
- [ ] 测试
- [ ] 发布iOS App

**预计工期：12天**

---

## 7. 目录结构

```
bazi_paipan/
├── lib/
│   ├── main.dart              # 入口
│   ├── app.dart                # App配置
│   │
│   ├── core/                  # 核心
│   │   ├── constants/         # 常量数据
│   │   │   ├── jiazi.dart    # 六十甲子
│   │   │   ├── canggan.dart  # 地支藏干
│   │   │   ├── nayin.dart    # 纳音五行
│   │   │   ├── shensha.dart  # 神煞规则
│   │   │   └── shishen.dart  # 十神
│   │   │
│   │   ├── utils/            # 工具
│   │   │   ├── bazi_calculator.dart  # 排盘核心
│   │   │   ├── dayun_calculator.dart # 大运计算
│   │   │   └── utils.dart
│   │   │
│   │   └── theme/            # 主题
│   │
│   ├── data/                  # 数据层
│   │   ├── models/           # 数据模型
│   │   │   ├── bazi_record.dart
│   │   │   └── user.dart
│   │   │
│   │   └── repositories/     # 仓储
│   │       └── bazi_repository.dart
│   │
│   ├── ui/                    # 页面
│   │   ├── pages/
│   │   │   ├── home/        # 首页
│   │   │   ├── form/        # 排盘表单
│   │   │   ├── result/      # 结果展示
│   │   │   ├── history/     # 历史记录
│   │   │   └── profile/     # 我的
│   │   │
│   │   └── widgets/         # 组件
│   │       ├── bazi_display.dart
│   │       ├── shishen_chart.dart
│   │       ├── yun_chart.dart
│   │       └── shensha_list.dart
│   │
│   └── services/              # 服务
│       └── storage_service.dart
│
├── ios/                       # iOS配置
├── android/                   # Android配置
├── pubspec.yaml
└── README.md
```

### Flutter 依赖

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # 状态管理
  flutter_riverpod: ^2.4.0
  
  # 本地存储
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  sqflite: ^2.3.0
  
  # UI组件
  fl_chart: ^0.65.0          # 图表
  table_calendar: ^3.0.9     # 日历
  
  # 工具
  intl: ^0.18.1              # 日期格式化
  uuid: ^4.2.1               # 生成ID
  share_plus: ^7.2.1         # 分享
  path_provider: ^2.1.1       # 文件路径
```

---

## 8. 下一步

- [ ] 确认技术选型（Flutter）
- [ ] 搭建Flutter项目
- [ ] 实现核心算法
- [ ] 开发页面
- [ ] 集成存储
- [ ] 测试发布
