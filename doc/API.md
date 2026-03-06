# ZenQuoteKit API 参考文档

本文档提供 ZenQuoteKit 的完整 API 参考。

## 目录

- [ZenQuote](#zenquote)
- [ZenContext](#zencontext)
- [ZenQuoteService](#zenquoteservice)
- [ZenQuoteWidget](#zenquotewidget)
- [ZenQuoteOverlay](#zenquoteoverlay)

---

## ZenQuote

禅语引用模型，表示单个引用。

### 构造函数

```dart
ZenQuote({
  required String text,
  required ZenContext context,
  String? trigger,
  String? author,
})
```

**参数:**

- `text`: 引用文本（必需）
- `context`: 引用上下文（必需）
- `trigger`: 触发条件（可选）
- `author`: 作者（可选）

**示例:**

```dart
final quote = ZenQuote(
  text: '一即是全，全即是一',
  context: ZenContext.general,
  author: '禅宗',
);
```

### 属性

#### text

```dart
String text
```

引用文本内容。

#### context

```dart
ZenContext context
```

引用的上下文类型。

#### trigger

```dart
String? trigger
```

触发条件（可选），如特定数字或操作。

#### author

```dart
String? author
```

引用作者（可选）。

---

## ZenContext

引用上下文枚举，定义引用的使用场景。

### 枚举值

```dart
enum ZenContext {
  calculation,  // 计算过程中
  equals,       // 按下等号时
  clear,        // 清除操作时
  error,        // 发生错误时
  zero,         // 零相关
  general,      // 通用引用
}
```

---

## ZenQuoteService

禅语引用服务，管理引用的获取和过滤。

### 构造函数

```dart
ZenQuoteService({
  List<ZenQuote>? quotes,
  Random? random,
  String language = 'zh',
})
```

**参数:**

- `quotes`: 自定义引用列表（可选）
- `random`: 随机数生成器（可选）
- `language`: 语言代码（默认 'zh'）

**示例:**

```dart
final service = ZenQuoteService(
  language: 'en',
);
```

### 属性

#### allQuotes

```dart
List<ZenQuote> get allQuotes
```

所有可用引用的只读列表。

#### quoteCount

```dart
int get quoteCount
```

引用总数。

**示例:**

```dart
print('Total quotes: ${service.quoteCount}');
```

### 方法

#### getQuote

```dart
ZenQuote? getQuote(ZenContext context, {String? trigger})
```

获取指定上下文的引用。

**参数:**

- `context`: 引用上下文
- `trigger`: 触发条件（可选）

**返回:** 匹配的引用，如果没有则返回 null

**示例:**

```dart
final quote = service.getQuote(
  ZenContext.calculation,
  trigger: '42',
);
```

#### getRandomQuote

```dart
ZenQuote getRandomQuote()
```

获取随机引用。

**返回:** 随机选择的引用

**示例:**

```dart
final quote = service.getRandomQuote();
```

#### shouldShowQuote

```dart
bool shouldShowQuote({double probability = 0.3})
```

判断是否应该显示引用（基于概率）。

**参数:**

- `probability`: 显示概率（0.0-1.0，默认 0.3）

**返回:** true 表示应该显示

**示例:**

```dart
if (service.shouldShowQuote(probability: 0.5)) {
  final quote = service.getQuote(ZenContext.general);
  // 显示引用
}
```

#### getQuotesForContext

```dart
List<ZenQuote> getQuotesForContext(ZenContext context)
```

获取指定上下文的所有引用。

**参数:**

- `context`: 引用上下文

**返回:** 匹配上下文的引用列表

**示例:**

```dart
final quotes = service.getQuotesForContext(ZenContext.calculation);
print('Found ${quotes.length} calculation quotes');
```

---

## ZenQuoteWidget

禅语引用显示 Widget，带有优雅的动画效果。

### 构造函数

```dart
ZenQuoteWidget({
  Key? key,
  required ZenQuote quote,
  required VoidCallback onDismiss,
  Duration? autoDismissDuration,
  Color? backgroundColor,
  Color? textColor,
  Color? accentColor,
  IconData? icon,
  bool showCloseButton = true,
})
```

**参数:**

- `quote`: 要显示的引用（必需）
- `onDismiss`: 关闭回调（必需）
- `autoDismissDuration`: 自动关闭时长（可选）
- `backgroundColor`: 背景颜色（可选）
- `textColor`: 文本颜色（可选）
- `accentColor`: 强调色（可选）
- `icon`: 图标（可选）
- `showCloseButton`: 是否显示关闭按钮（默认 true）

**示例:**

```dart
ZenQuoteWidget(
  quote: quote,
  onDismiss: () => Navigator.pop(context),
  backgroundColor: Colors.blue.shade50,
  textColor: Colors.blue.shade900,
  accentColor: Colors.blue,
  icon: Icons.spa,
  autoDismissDuration: Duration(seconds: 5),
)
```

---

## ZenQuoteOverlay

便捷的覆盖层 Widget，用于在应用中显示引用。

### 构造函数

```dart
ZenQuoteOverlay({
  Key? key,
  required Widget child,
  ZenQuote? quote,
  required VoidCallback onDismiss,
  ZenQuotePosition position = ZenQuotePosition.top,
  Duration? autoDismissDuration,
  Color? backgroundColor,
  Color? textColor,
  Color? accentColor,
  IconData? icon,
  bool showCloseButton = true,
})
```

**参数:**

- `child`: 下层显示的 Widget（必需）
- `quote`: 要显示的引用（null 表示不显示）
- `onDismiss`: 关闭回调（必需）
- `position`: 显示位置（默认顶部）
- 其他参数同 ZenQuoteWidget

**示例:**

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

### ZenQuotePosition

```dart
enum ZenQuotePosition {
  top,    // 顶部显示
  bottom, // 底部显示
}
```

---

## 使用示例

### 完整示例

```dart
import 'package:flutter/material.dart';
import 'package:zen_quote_kit/zen_quote_kit.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final service = ZenQuoteService(language: 'zh');
  ZenQuote? currentQuote;

  void showQuote(ZenContext context) {
    if (service.shouldShowQuote(probability: 0.3)) {
      setState(() {
        currentQuote = service.getQuote(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ZenQuoteOverlay(
        quote: currentQuote,
        onDismiss: () => setState(() => currentQuote = null),
        position: ZenQuotePosition.top,
        child: Scaffold(
          appBar: AppBar(title: Text('Zen Quote Demo')),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => showQuote(ZenContext.general),
                  child: Text('Show Quote'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

---

**文档版本**: 1.0  
**更新日期**: 2026-03-07  
**作者**: ZenKitX Team
