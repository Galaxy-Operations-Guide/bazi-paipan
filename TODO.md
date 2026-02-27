# 八字排盘软件 - 项目计划

> 更新：2026-02-27

---

## 完成状态

### 文档
- [x] PRD.md - 产品需求文档
- [x] TECH.md - 技术方案
- [x] SPEC.md - 详细功能规格
- [x] PROTOTYPE.md - UI 原型设计
- [x] UI风格指南.md - UI设计规范
- [x] 竞品分析.md - 市场分析
- [x] 项目协调报告.md - PMO整合

### 代码框架
- [x] pubspec.yaml - Flutter配置
- [x] main.dart - 入口文件
- [x] app.dart - App配置
- [x] core/theme/app_theme.dart - 主题
- [x] core/models/bazi_record.dart - 数据模型

### 页面
- [x] home_page.dart - 首页
- [x] form_page.dart - 排盘表单
- [x] result_page.dart - 结果展示
- [x] history_page.dart - 历史记录
- [x] profile_page.dart - 我的

### 组件
- [x] bazi_display.dart - 八字展示
- [x] shishen_card.dart - 十神卡片
- [x] nayin_card.dart - 纳音卡片
- [x] kongwang_card.dart - 空亡卡片
- [x] shensha_card.dart - 神煞卡片
- [x] dayun_card.dart - 大运卡片

### 算法 (酥饼)
- [x] jiazi.dart - 六十甲子
- [x] canggan.dart - 地支藏干
- [x] nayin.dart - 纳音五行
- [x] kongwang.dart - 空亡表
- [x] shishen.dart - 十神
- [x] bazi_calculator.dart - 八字计算
- [x] dayun_calculator.dart - 大运计算

---

## 待完成

- [ ] 安装 Flutter 环境
- [ ] flutter pub get 安装依赖
- [ ] 生成 Hive adapter (build_runner)
- [ ] 接入核心算法到 result_page
- [ ] 实现 Hive 存储
- [ ] 测试运行
- [ ] iOS 构建

---

## 文件结构

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/    # 常量数据
│   ├── models/      # 数据模型
│   ├── theme/       # 主题
│   └── utils/       # 工具
└── ui/
    ├── pages/       # 页面
    └── widgets/    # 组件
```
