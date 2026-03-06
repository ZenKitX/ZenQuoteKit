import '../models/zen_quote.dart';
import '../models/zen_context.dart';

/// Chinese zen quotes collection
final List<ZenQuote> chineseQuotes = [
  // Calculation related
  const ZenQuote(
    text: '一即一切，一切即一',
    context: ZenContext.calculation,
    trigger: '1',
  ),
  const ZenQuote(text: '空即是色，色即是空', context: ZenContext.zero, trigger: '0'),
  const ZenQuote(text: '万法归一，一归何处', context: ZenContext.equals),
  const ZenQuote(text: '加法是聚，减法是散，聚散皆自然', context: ZenContext.calculation),

  // Clear related
  const ZenQuote(text: '放下执念，心自清明', context: ZenContext.clear),
  const ZenQuote(text: '归零，是为了更好的开始', context: ZenContext.clear),
  const ZenQuote(text: '清空过去，活在当下', context: ZenContext.clear),
  const ZenQuote(text: '舍得舍得，有舍才有得', context: ZenContext.clear),

  // Error related
  const ZenQuote(text: '错误亦是修行', context: ZenContext.error),
  const ZenQuote(text: '无常即是常', context: ZenContext.error),
  const ZenQuote(text: '失败乃成功之母', context: ZenContext.error),

  // General zen quotes
  const ZenQuote(text: '心静自然凉', context: ZenContext.general),
  const ZenQuote(text: '行住坐卧，皆是修行', context: ZenContext.general),
  const ZenQuote(text: '一花一世界，一叶一菩提', context: ZenContext.general),
  const ZenQuote(text: '念起即觉，觉即不随', context: ZenContext.general),
  const ZenQuote(text: '本来无一物，何处惹尘埃', context: ZenContext.general),
  const ZenQuote(text: '平常心是道', context: ZenContext.general),
  const ZenQuote(text: '行亦禅，坐亦禅', context: ZenContext.general),
  const ZenQuote(text: '静而后能安，安而后能虑', context: ZenContext.general),
  const ZenQuote(text: '万物静观皆自得', context: ZenContext.general),
  const ZenQuote(text: '心无挂碍，无挂碍故', context: ZenContext.general),
  const ZenQuote(text: '知足常乐', context: ZenContext.general),
  const ZenQuote(text: '随遇而安', context: ZenContext.general),

  // Number related
  const ZenQuote(
    text: '二元对立，阴阳调和',
    context: ZenContext.calculation,
    trigger: '2',
  ),
  const ZenQuote(text: '三生万物', context: ZenContext.calculation, trigger: '3'),
  const ZenQuote(
    text: '四季轮回，周而复始',
    context: ZenContext.calculation,
    trigger: '4',
  ),
  const ZenQuote(text: '五蕴皆空', context: ZenContext.calculation, trigger: '5'),
  const ZenQuote(text: '六根清净', context: ZenContext.calculation, trigger: '6'),
  const ZenQuote(text: '七宝庄严', context: ZenContext.calculation, trigger: '7'),
  const ZenQuote(text: '八正道', context: ZenContext.calculation, trigger: '8'),
  const ZenQuote(text: '九九归一', context: ZenContext.calculation, trigger: '9'),

  // Special results
  const ZenQuote(text: '十全十美', context: ZenContext.equals, trigger: '10'),
  const ZenQuote(text: '圆满即是完美', context: ZenContext.equals, trigger: '100'),
  const ZenQuote(
    text: '千里之行，始于足下',
    context: ZenContext.equals,
    trigger: '1000',
  ),
];
