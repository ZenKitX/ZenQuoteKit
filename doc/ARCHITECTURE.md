# ZenQuoteKit 架构设计

本文档描述 ZenQuoteKit 项目的架构设计原则和实现方案。

## 目录

1. [设计原则](#设计原则)
2. [目录结构](#目录结构)
3. [模块划分](#模块划分)
4. [数据流](#数据流)
5. [扩展指南](#扩展指南)

## 设计原则

### 1. 简单性原则 (Simplicity)

ZenQuoteKit 提供简单直观的 API，易于理解和使用。

**优势:**

- 快速上手
- 减少学习成本
- 降低出错概率

### 2. 单一职责原则 (Single Responsibility Principle)

每个类只负责一个明确的功能。

**示例:**

- `ZenQuote` 只负责数据模型
- `ZenQuoteService` 只负责引用管理
- `ZenQuoteWidget` 只负责 UI 展示

### 3. 开闭原则 (Open-Closed Principle)

对扩展开放，对修改关闭。

**实现:**

- 通过自定义引用列表扩展内容
- 通过参数自定义 UI 样式
- 通过继承扩展功能

### 4. 性能优先 (Performance First)

优化常见操作的性能。

**优势:**

- 快速查询和过滤
- 流畅的动画体验
- 低内存占用

## 目录结构

```
lib/
├── zen_quote_kit.dart            # 主导出文件
└── src/                          # 源代码目录
    ├── data/                     # 引用数据
    │   ├── quotes_chinese.dart   # 中文引用
    │   ├── quotes_english.dart   # 英文引用
    │   └── quotes_japanese.dart  # 日文引用
    ├── models/                   # 数据模型
    │   ├── zen_context.dart      # 上下文枚举
    │   └── zen_quote.dart        # 引用模型
    ├── services/                 # 服务层
    │   └── zen_quote_service.dart # 引用服务
    └── widgets/                  # UI 组件
        ├── zen_quote_overlay.dart # 覆盖层组件
        └── zen_quote_widget.dart  # 引用显示组件

test/                             # 测试目录
├── zen_quote_service_test.dart   # 服务测试
└── zen_quote_widget_test.dart    # UI 测试

example/                          # 示例应用
└── lib/
    └── main.dart                 # 示例代码
```

## 模块划分

### Models（数据模型）

定义数据结构和枚举类型。

#### ZenQuote

**职责:**

- 表示单个禅语引用
- 包含文本、上下文、触发条件和作者信息

**特点:**

- 不可变对象
- 支持可选的触发条件
- 支持作者信息

**示例:**

```dart
final quote = ZenQuote(
  text: '空即是色，色即是空',
  context: ZenContext.general,
  author: '般若心经',
);
```

#### ZenContext

**职责:**

- 定义引用的使用场景
- 提供类型安全的上下文枚举

**枚举值:**

- `calculation`: 计算过程中
- `equals`: 按下等号时
- `clear`: 清除操作时
- `error`: 发生错误时
- `zero`: 零相关
- `general`: 通用引用

### Data（引用数据）

提供内置的多语言引用集合。

#### 语言支持

- **中文 (quotes_chinese.dart)**: 30+ 中文禅语
- **英文 (quotes_english.dart)**: 30+ 英文引用
- **日文 (quotes_japanese.dart)**: 30+ 日文引用

**特点:**

- 按上下文分类
- 支持触发条件（如特定数字）
- 包含作者信息

### Services（服务层）

实现业务逻辑和引用管理。

#### ZenQuoteService

**职责:**

- 管理引用集合
- 提供查询和过滤接口
- 实现随机选择逻辑
- 控制显示概率

**特点:**

- 支持多语言
- 支持自定义引用
- 高效的查询算法
- 可配置的随机性

**示例:**

```dart
final service = ZenQuoteService(
  language: 'en',
);
final quote = service.getQuote(
  ZenContext.calculation,
  trigger: '42',
);
```

### Widgets（UI 组件）

提供可复用的 UI 组件。

#### ZenQuoteWidget

**职责:**

- 显示单个引用
- 提供优雅的动画效果
- 处理用户交互

**特点:**

- 淡入淡出动画
- 滑动动画
- 自动关闭
- 高度可定制

#### ZenQuoteOverlay

**职责:**

- 提供便捷的覆盖层
- 管理引用的显示和隐藏
- 支持顶部/底部位置

**特点:**

- 简单的集成方式
- 灵活的位置控制
- 透明的事件传递

## 数据流

### 显示引用

```
用户操作
    ↓
调用 service.getQuote()
    ↓
过滤匹配的引用
    ↓
随机选择一个
    ↓
返回 ZenQuote
    ↓
更新 UI 状态
    ↓
ZenQuoteWidget 显示
    ↓
动画播放
```

### 多语言支持

```
创建 ZenQuoteService
    ↓
指定 language 参数
    ↓
加载对应语言的引用集合
    ↓
提供该语言的引用
```

### 触发条件匹配

```
调用 getQuote(context, trigger)
    ↓
过滤匹配 context 的引用
    ↓
进一步过滤匹配 trigger 的引用
    ↓
如果有匹配的，优先返回
    ↓
否则返回该 context 的随机引用
```

## 扩展指南

### 添加新语言

创建新的引用文件：

```dart
// lib/src/data/quotes_korean.dart
import '../models/zen_context.dart';
import '../models/zen_quote.dart';

final koreanQuotes = [
  ZenQuote(
    text: '마음이 평온하면 세상도 평온하다',
    context: ZenContext.general,
    author: '한국 속담',
  ),
  // 更多引用...
];
```

更新 ZenQuoteService：

```dart
List<ZenQuote> _getDefaultQuotes() {
  switch (language) {
    case 'zh':
      return chineseQuotes;
    case 'en':
      return englishQuotes;
    case 'ja':
      return japaneseQuotes;
    case 'ko':
      return koreanQuotes;  // 添加韩语支持
    default:
      return chineseQuotes;
  }
}
```

### 自定义引用集合

使用自定义引用：

```dart
final customQuotes = [
  ZenQuote(
    text: 'Your custom quote',
    context: ZenContext.general,
    author: 'You',
  ),
  ZenQuote(
    text: 'Another quote',
    context: ZenContext.calculation,
    trigger: '42',
  ),
];

final service = ZenQuoteService(quotes: customQuotes);
```

混合内置和自定义引用：

```dart
final mixedQuotes = [
  ...chineseQuotes,
  ...customQuotes,
];

final service = ZenQuoteService(quotes: mixedQuotes);
```

### 自定义 UI 样式

完全自定义样式：

```dart
ZenQuoteWidget(
  quote: quote,
  onDismiss: () => Navigator.pop(context),
  backgroundColor: Colors.purple.shade50,
  textColor: Colors.purple.shade900,
  accentColor: Colors.purple,
  icon: Icons.favorite,
  showCloseButton: true,
  autoDismissDuration: Duration(seconds: 8),
)
```

### 扩展 ZenQuoteService

继承并添加自定义功能：

```dart
class AdvancedZenQuoteService extends ZenQuoteService {
  AdvancedZenQuoteService({
    super.quotes,
    super.random,
    super.language,
  });

  // 添加按作者过滤
  List<ZenQuote> getQuotesByAuthor(String author) {
    return allQuotes
        .where((quote) => quote.author == author)
        .toList();
  }

  // 添加搜索功能
  List<ZenQuote> searchQuotes(String keyword) {
    return allQuotes
        .where((quote) => quote.text.contains(keyword))
        .toList();
  }

  // 添加收藏功能
  final Set<String> _favorites = {};

  void addFavorite(ZenQuote quote) {
    _favorites.add(quote.text);
  }

  List<ZenQuote> getFavorites() {
    return allQuotes
        .where((quote) => _favorites.contains(quote.text))
        .toList();
  }
}
```

### 自定义动画

创建自定义动画 Widget：

```dart
class CustomZenQuoteWidget extends StatefulWidget {
  final ZenQuote quote;
  final VoidCallback onDismiss;

  const CustomZenQuoteWidget({
    Key? key,
    required this.quote,
    required this.onDismiss,
  }) : super(key: key);

  @override
  State<CustomZenQuoteWidget> createState() => _CustomZenQuoteWidgetState();
}

class _CustomZenQuoteWidgetState extends State<CustomZenQuoteWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _rotationAnimation = Tween<double>(begin: -0.1, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.quote.text,
                      style: TextStyle(fontSize: 18),
                    ),
                    if (widget.quote.author != null)
                      Text(
                        '— ${widget.quote.author}',
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: widget.onDismiss,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
```

## 设计模式

### 策略模式 (Strategy Pattern)

ZenQuoteService 使用策略模式选择引用：

- 根据上下文选择
- 根据触发条件过滤
- 随机选择策略

### 工厂模式 (Factory Pattern)

语言选择使用工厂模式：

- 根据语言代码创建引用集合
- 支持扩展新语言

### 组合模式 (Composite Pattern)

ZenQuoteOverlay 使用组合模式：

- 包装子 Widget
- 添加覆盖层功能

## 性能优化

### 1. 内存管理

引用数据在编译时确定：

```dart
final chineseQuotes = [
  // 编译时常量
];
```

### 2. 查询优化

使用高效的过滤算法：

```dart
List<ZenQuote> getQuotesForContext(ZenContext context) {
  return _quotes.where((quote) => quote.context == context).toList();
}
```

### 3. 动画优化

使用 Flutter 的高性能动画：

- AnimationController 复用
- 使用 Curves 优化动画曲线
- 及时释放资源

## 最佳实践

### 1. 使用 const

```dart
// ✅ 好的做法
const quote = ZenQuote(
  text: 'Text',
  context: ZenContext.general,
);

// ❌ 不好的做法
final quote = ZenQuote(
  text: 'Text',
  context: ZenContext.general,
);
```

### 2. 概率控制

```dart
// ✅ 好的做法
if (service.shouldShowQuote(probability: 0.3)) {
  final quote = service.getQuote(context);
  // 显示引用
}

// ❌ 不好的做法
final quote = service.getQuote(context);
// 总是显示
```

### 3. 资源清理

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  final service = ZenQuoteService();

  @override
  void dispose() {
    // 清理资源（如果有）
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

## 总结

ZenQuoteKit 的架构设计遵循 SOLID 原则和常见设计模式，通过模块化、可扩展的设计，实现了：

1. **简单易用**：直观的 API 设计
2. **高性能**：优化的数据结构和算法
3. **易扩展**：支持自定义和扩展
4. **多语言**：内置多语言支持
5. **优雅动画**：流畅的用户体验

这种设计为项目的长期发展和维护奠定了坚实的基础。

---

**文档版本**: 1.0  
**创建日期**: 2026-03-07  
**作者**: ZenKitX Team
