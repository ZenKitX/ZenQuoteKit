# ZenQuoteKit 代码风格指南

本文档定义了 ZenQuoteKit 项目的代码风格规范。

## 基本原则

1. **一致性**: 保持代码风格一致
2. **可读性**: 代码应该易于理解
3. **简洁性**: 避免不必要的复杂性
4. **可维护性**: 便于后续维护和扩展

## 命名规范

### 文件命名

- 使用 `snake_case`（小写下划线）
- 文件名应该描述其内容

```dart
// 好的示例
zen_quote_service.dart
zen_quote.dart
zen_quote_widget.dart

// 不好的示例
ZenQuoteService.dart
zenQuote.dart
ZenQuoteWidget.dart
```

### 类命名

- 使用 `PascalCase`（大驼峰）
- 类名应该是名词或名词短语

```dart
// 好的示例
class ZenQuoteService {}
class ZenQuote {}
class ZenQuoteWidget {}

// 不好的示例
class zenQuoteService {}
class zen_quote {}
class ZenQuote_Widget {}
```

### 变量和方法命名

- 使用 `camelCase`（小驼峰）
- 变量名应该是名词
- 方法名应该是动词或动词短语
- 布尔变量使用 `is`、`has`、`can` 等前缀

```dart
// 好的示例
final service = ZenQuoteService();
final isVisible = true;
final hasQuote = false;

ZenQuote? getQuote(ZenContext context) {}
bool shouldShowQuote() {}

// 不好的示例
final Service = ZenQuoteService();
final visible = true;

ZenQuote? gettingQuote(ZenContext context) {}
```

### 常量命名

- 使用 `lowerCamelCase`
- 编译时常量使用 `const`

```dart
// 好的示例
const defaultProbability = 0.3;
const defaultLanguage = 'zh';

// 不好的示例
const DEFAULT_PROBABILITY = 0.3;
const DEFAULT_LANGUAGE = 'zh';
```

### 枚举命名

- 枚举类型使用 `PascalCase`
- 枚举值使用 `camelCase`

```dart
// 好的示例
enum ZenContext {
  calculation,
  equals,
  clear,
}

// 不好的示例
enum zen_context {
  CALCULATION,
  EQUALS,
  CLEAR,
}
```

## 代码格式

### 缩进

- 使用 2 个空格缩进
- 不使用 Tab

### 行长度

- 每行最多 80 个字符
- 超过时适当换行

```dart
// 好的示例
final quote = ZenQuote(
  text: 'Long quote text',
  context: ZenContext.general,
  author: 'Author name',
);

// 不好的示例
final quote = ZenQuote(text: 'Long quote text', context: ZenContext.general, author: 'Author name');
```

### 尾随逗号

- 多行参数列表使用尾随逗号
- 有助于格式化和 diff

```dart
// 好的示例
final service = ZenQuoteService(
  language: 'en',
  quotes: customQuotes,
);

// 不好的示例
final service = ZenQuoteService(
  language: 'en',
  quotes: customQuotes
);
```

## 文档注释

### 公共 API

- 所有公共类、方法、属性必须有文档注释
- 使用 `///` 三斜线注释
- 第一行是简短描述（一句话）
- 详细说明另起段落
- 包含使用示例

```dart
/// 禅语引用服务。
///
/// 提供引用的查询、过滤和随机选择功能。
///
/// ## 使用示例
///
/// ```dart
/// final service = ZenQuoteService(language: 'en');
/// final quote = service.getQuote(ZenContext.general);
/// ```
class ZenQuoteService {
  /// 获取指定上下文的引用。
  ///
  /// 参数:
  /// - [context]: 引用上下文
  /// - [trigger]: 可选的触发条件
  ///
  /// 返回匹配的引用，如果没有则返回 null。
  ZenQuote? getQuote(ZenContext context, {String? trigger}) {
    // 实现
  }
}
```

## 最佳实践

### 使用 const

- 尽可能使用 `const` 构造函数
- 编译时常量使用 `const`

```dart
// 好的示例
const quote = ZenQuote(
  text: 'Text',
  context: ZenContext.general,
);

// 不好的示例
final quote = ZenQuote(
  text: 'Text',
  context: ZenContext.general,
);
```

### 使用 final

- 不可变变量使用 `final`
- 优先使用 `final` 而不是 `var`

```dart
// 好的示例
final service = ZenQuoteService();
final quote = service.getQuote(ZenContext.general);

// 不好的示例
var service = ZenQuoteService();
var quote = service.getQuote(ZenContext.general);
```

### 避免 null

- 使用非空类型
- 必要时使用 `?` 标记可空类型
- 使用 `required` 标记必需参数

```dart
// 好的示例
class ZenQuote {
  final String text;
  final ZenContext context;
  final String? trigger;
  final String? author;
  
  const ZenQuote({
    required this.text,
    required this.context,
    this.trigger,
    this.author,
  });
}

// 不好的示例
class ZenQuote {
  String? text;
  ZenContext? context;
  String? trigger;
  
  ZenQuote({
    this.text,
    this.context,
    this.trigger,
  });
}
```

### 使用命名参数

- 多个参数时使用命名参数
- 提高可读性

```dart
// 好的示例
final service = ZenQuoteService(
  language: 'en',
  quotes: customQuotes,
);

// 不好的示例
final service = ZenQuoteService('en', customQuotes);
```

## 测试风格

### 测试命名

- 使用描述性的测试名称
- 说明测试的内容和期望

```dart
test('getQuote 应该返回匹配上下文的引用', () {
  final service = ZenQuoteService();
  final quote = service.getQuote(ZenContext.general);
  
  expect(quote, isNotNull);
  expect(quote!.context, ZenContext.general);
});
```

### 测试组织

- 使用 `group` 组织相关测试
- 使用 `setUp` 和 `tearDown` 管理测试状态

```dart
group('ZenQuoteService', () {
  late ZenQuoteService service;

  setUp(() {
    service = ZenQuoteService();
  });

  group('getQuote', () {
    test('返回匹配上下文的引用', () {
      final quote = service.getQuote(ZenContext.general);
      expect(quote, isNotNull);
    });

    test('支持触发条件', () {
      final quote = service.getQuote(
        ZenContext.calculation,
        trigger: '42',
      );
      expect(quote, isNotNull);
    });
  });
});
```

## Widget 规范

### StatelessWidget vs StatefulWidget

- 无状态使用 StatelessWidget
- 有状态使用 StatefulWidget

```dart
// 无状态
class ZenQuoteDisplay extends StatelessWidget {
  final ZenQuote quote;

  const ZenQuoteDisplay({
    Key? key,
    required this.quote,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(quote.text);
  }
}

// 有状态
class ZenQuoteWidget extends StatefulWidget {
  final ZenQuote quote;

  const ZenQuoteWidget({
    Key? key,
    required this.quote,
  }) : super(key: key);

  @override
  State<ZenQuoteWidget> createState() => _ZenQuoteWidgetState();
}
```

## 工具

### 格式化

```bash
# 格式化所有文件
dart format .

# 检查格式（不修改）
dart format --output=none --set-exit-if-changed .
```

### 分析

```bash
# 运行代码分析
flutter analyze

# 修复可自动修复的问题
dart fix --apply
```

### 测试

```bash
# 运行所有测试
flutter test

# 运行特定测试
flutter test test/zen_quote_service_test.dart

# 生成覆盖率报告
flutter test --coverage
```

---

遵循这些规范将帮助保持代码库的一致性和可维护性。

**文档版本**: 1.0  
**创建日期**: 2026-03-07  
**作者**: ZenKitX Team
