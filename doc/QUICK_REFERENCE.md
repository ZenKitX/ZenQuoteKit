# ZenQuoteKit 快速参考

快速查找常用 API 和代码示例。

## 快速开始

### 安装

```yaml
dependencies:
  zen_quote_kit: ^0.1.0
```

### 基本使用

```dart
import 'package:zen_quote_kit/zen_quote_kit.dart';

// 创建服务
final service = ZenQuoteService();

// 获取引用
final quote = service.getQuote(ZenContext.general);

// 显示引用
if (quote != null) {
  showDialog(
    context: context,
    builder: (context) => ZenQuoteWidget(
      quote: quote,
      onDismiss: () => Navigator.pop(context),
    ),
  );
}
```

## 常用 API

### ZenQuoteService

```dart
// 创建服务（默认中文）
final service = ZenQuoteService();

// 指定语言
final enService = ZenQuoteService(language: 'en');
final jaService = ZenQuoteService(language: 'ja');

// 自定义引用
final customService = ZenQuoteService(quotes: myQuotes);

// 获取引用
final quote = service.getQuote(ZenContext.calculation);

// 带触发条件
final quote42 = service.getQuote(
  ZenContext.calculation,
  trigger: '42',
);

// 随机引用
final randomQuote = service.getRandomQuote();

// 概率控制
if (service.shouldShowQuote(probability: 0.3)) {
  // 30% 概率显示
}

// 获取所有引用
final allQuotes = service.allQuotes;

// 获取引用数量
final count = service.quoteCount;

// 按上下文过滤
final calcQuotes = service.getQuotesForContext(ZenContext.calculation);
```

### ZenContext

```dart
ZenContext.calculation  // 计算中
ZenContext.equals       // 等号
ZenContext.clear        // 清除
ZenContext.error        // 错误
ZenContext.zero         // 零
ZenContext.general      // 通用
```

### ZenQuoteWidget

```dart
ZenQuoteWidget(
  quote: quote,
  onDismiss: () => Navigator.pop(context),
  
  // 可选参数
  autoDismissDuration: Duration(seconds: 5),
  backgroundColor: Colors.blue.shade50,
  textColor: Colors.blue.shade900,
  accentColor: Colors.blue,
  icon: Icons.spa,
  showCloseButton: true,
)
```

### ZenQuoteOverlay

```dart
ZenQuoteOverlay(
  quote: currentQuote,
  onDismiss: () => setState(() => currentQuote = null),
  position: ZenQuotePosition.top,
  child: Scaffold(
    body: YourContent(),
  ),
)
```

## 常见场景

### 计算器应用

```dart
class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final service = ZenQuoteService();
  ZenQuote? currentQuote;

  void onEquals() {
    // 计算逻辑...
    
    // 显示引用
    if (service.shouldShowQuote(probability: 0.3)) {
      setState(() {
        currentQuote = service.getQuote(ZenContext.equals);
      });
    }
  }

  void onClear() {
    // 清除逻辑...
    
    // 显示引用
    if (service.shouldShowQuote(probability: 0.2)) {
      setState(() {
        currentQuote = service.getQuote(ZenContext.clear);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ZenQuoteOverlay(
      quote: currentQuote,
      onDismiss: () => setState(() => currentQuote = null),
      child: Scaffold(
        // 计算器 UI
      ),
    );
  }
}
```

### 多语言支持

```dart
class Settings extends StatefulWidget {
  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  String language = 'zh';
  late ZenQuoteService service;

  @override
  void initState() {
    super.initState();
    service = ZenQuoteService(language: language);
  }

  void changeLanguage(String newLanguage) {
    setState(() {
      language = newLanguage;
      service = ZenQuoteService(language: language);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButton<String>(
          value: language,
          items: [
            DropdownMenuItem(value: 'zh', child: Text('中文')),
            DropdownMenuItem(value: 'en', child: Text('English')),
            DropdownMenuItem(value: 'ja', child: Text('日本語')),
          ],
          onChanged: (value) => changeLanguage(value!),
        ),
      ],
    );
  }
}
```

### 自定义引用

```dart
final myQuotes = [
  ZenQuote(
    text: '代码如诗，简洁为美',
    context: ZenContext.general,
    author: '程序员格言',
  ),
  ZenQuote(
    text: '调试是一门艺术',
    context: ZenContext.error,
    author: '开发者智慧',
  ),
  ZenQuote(
    text: '从零开始，创造无限',
    context: ZenContext.zero,
    trigger: '0',
  ),
];

final service = ZenQuoteService(quotes: myQuotes);
```

### 混合引用

```dart
import 'package:zen_quote_kit/src/data/quotes_chinese.dart';
import 'package:zen_quote_kit/src/data/quotes_english.dart';

final mixedQuotes = [
  ...chineseQuotes,
  ...englishQuotes,
  ...myCustomQuotes,
];

final service = ZenQuoteService(quotes: mixedQuotes);
```

## 样式定制

### 主题色

```dart
// 蓝色主题
ZenQuoteWidget(
  quote: quote,
  onDismiss: onDismiss,
  backgroundColor: Colors.blue.shade50,
  textColor: Colors.blue.shade900,
  accentColor: Colors.blue,
)

// 紫色主题
ZenQuoteWidget(
  quote: quote,
  onDismiss: onDismiss,
  backgroundColor: Colors.purple.shade50,
  textColor: Colors.purple.shade900,
  accentColor: Colors.purple,
)

// 绿色主题
ZenQuoteWidget(
  quote: quote,
  onDismiss: onDismiss,
  backgroundColor: Colors.green.shade50,
  textColor: Colors.green.shade900,
  accentColor: Colors.green,
)
```

### 自定义图标

```dart
ZenQuoteWidget(
  quote: quote,
  onDismiss: onDismiss,
  icon: Icons.spa,           // 禅意
  // icon: Icons.favorite,   // 爱心
  // icon: Icons.star,       // 星星
  // icon: Icons.lightbulb,  // 灯泡
)
```

### 位置控制

```dart
// 顶部显示
ZenQuoteOverlay(
  quote: quote,
  onDismiss: onDismiss,
  position: ZenQuotePosition.top,
  child: child,
)

// 底部显示
ZenQuoteOverlay(
  quote: quote,
  onDismiss: onDismiss,
  position: ZenQuotePosition.bottom,
  child: child,
)
```

## 性能优化

### 概率控制

```dart
// 不要每次都显示
if (service.shouldShowQuote(probability: 0.3)) {
  // 只有 30% 的概率显示
  final quote = service.getQuote(context);
}
```

### 复用服务

```dart
// ✅ 好的做法 - 复用服务实例
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final service = ZenQuoteService(); // 创建一次

  @override
  Widget build(BuildContext context) {
    // 多次使用同一个实例
    return Container();
  }
}

// ❌ 不好的做法 - 重复创建
Widget build(BuildContext context) {
  final service = ZenQuoteService(); // 每次 build 都创建
  return Container();
}
```

## 调试技巧

### 查看所有引用

```dart
final service = ZenQuoteService();
print('Total quotes: ${service.quoteCount}');

for (final quote in service.allQuotes) {
  print('${quote.context}: ${quote.text}');
}
```

### 测试特定触发条件

```dart
final service = ZenQuoteService();
final triggers = ['0', '1', '42', '100', '1000'];

for (final trigger in triggers) {
  final quote = service.getQuote(
    ZenContext.calculation,
    trigger: trigger,
  );
  print('Trigger $trigger: ${quote?.text ?? "No quote"}');
}
```

### 测试所有上下文

```dart
final service = ZenQuoteService();
final contexts = ZenContext.values;

for (final context in contexts) {
  final quotes = service.getQuotesForContext(context);
  print('$context: ${quotes.length} quotes');
}
```

---

**文档版本**: 1.0  
**更新日期**: 2026-03-07  
**作者**: ZenKitX Team
