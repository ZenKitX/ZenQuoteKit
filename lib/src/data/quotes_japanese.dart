import '../models/zen_quote.dart';
import '../models/zen_context.dart';

/// Japanese zen quotes collection
final List<ZenQuote> japaneseQuotes = [
  // Calculation related
  const ZenQuote(
    text: '一即一切、一切即一',
    context: ZenContext.calculation,
    trigger: '1',
  ),
  const ZenQuote(text: '空即是色、色即是空', context: ZenContext.zero, trigger: '0'),
  const ZenQuote(text: '万法帰一、一帰何処', context: ZenContext.equals),
  const ZenQuote(
    text: '足し算は集まり、引き算は散らばり、どちらも自然',
    context: ZenContext.calculation,
  ),

  // Clear related
  const ZenQuote(text: '執着を手放せば、心は自ずと清らかになる', context: ZenContext.clear),
  const ZenQuote(text: 'ゼロに戻ることは、新しい始まりのため', context: ZenContext.clear),
  const ZenQuote(text: '過去を消し、今を生きる', context: ZenContext.clear),
  const ZenQuote(text: '捨てることで得る', context: ZenContext.clear),

  // Error related
  const ZenQuote(text: '間違いも修行の一部', context: ZenContext.error),
  const ZenQuote(text: '無常こそが常', context: ZenContext.error),
  const ZenQuote(text: '失敗は成功の母', context: ZenContext.error),

  // General zen quotes
  const ZenQuote(text: '心静かなれば自ずと涼し', context: ZenContext.general),
  const ZenQuote(text: '行住坐臥、皆これ修行', context: ZenContext.general),
  const ZenQuote(text: '一花一世界、一葉一菩提', context: ZenContext.general),
  const ZenQuote(text: '念起即覚、覚即不随', context: ZenContext.general),
  const ZenQuote(text: '本来無一物、何処惹塵埃', context: ZenContext.general),
  const ZenQuote(text: '平常心是道', context: ZenContext.general),
  const ZenQuote(text: '行くも禅、座るも禅', context: ZenContext.general),
  const ZenQuote(text: '静かなれば安らぎ、安らげば慮る', context: ZenContext.general),
  const ZenQuote(text: '万物静観皆自得', context: ZenContext.general),
  const ZenQuote(text: '心無罣礙、無罣礙故', context: ZenContext.general),
  const ZenQuote(text: '知足常楽', context: ZenContext.general),
  const ZenQuote(text: '随所に安んず', context: ZenContext.general),

  // Number related
  const ZenQuote(
    text: '二元対立、陰陽調和',
    context: ZenContext.calculation,
    trigger: '2',
  ),
  const ZenQuote(text: '三生万物', context: ZenContext.calculation, trigger: '3'),
  const ZenQuote(
    text: '四季輪廻、周而復始',
    context: ZenContext.calculation,
    trigger: '4',
  ),
  const ZenQuote(text: '五蘊皆空', context: ZenContext.calculation, trigger: '5'),
  const ZenQuote(text: '六根清浄', context: ZenContext.calculation, trigger: '6'),
  const ZenQuote(text: '七宝荘厳', context: ZenContext.calculation, trigger: '7'),
  const ZenQuote(text: '八正道', context: ZenContext.calculation, trigger: '8'),
  const ZenQuote(text: '九九帰一', context: ZenContext.calculation, trigger: '9'),

  // Special results
  const ZenQuote(text: '十全十美', context: ZenContext.equals, trigger: '10'),
  const ZenQuote(text: '円満即是完璧', context: ZenContext.equals, trigger: '100'),
  const ZenQuote(
    text: '千里の道も一歩から',
    context: ZenContext.equals,
    trigger: '1000',
  ),
];
