import '../models/zen_quote.dart';
import '../models/zen_context.dart';

/// English zen quotes collection
final List<ZenQuote> englishQuotes = [
  // Calculation related
  const ZenQuote(
    text: 'One is all, all is one',
    context: ZenContext.calculation,
    trigger: '1',
  ),
  const ZenQuote(
    text: 'Emptiness is form, form is emptiness',
    context: ZenContext.zero,
    trigger: '0',
  ),
  const ZenQuote(
    text: 'All paths lead to one, where does one lead?',
    context: ZenContext.equals,
  ),
  const ZenQuote(
    text: 'Addition gathers, subtraction scatters, both are natural',
    context: ZenContext.calculation,
  ),

  // Clear related
  const ZenQuote(
    text: 'Let go of attachment, clarity follows',
    context: ZenContext.clear,
  ),
  const ZenQuote(
    text: 'Return to zero for a fresh start',
    context: ZenContext.clear,
  ),
  const ZenQuote(
    text: 'Clear the past, live in the present',
    context: ZenContext.clear,
  ),
  const ZenQuote(text: 'In letting go, we receive', context: ZenContext.clear),

  // Error related
  const ZenQuote(
    text: 'Mistakes are part of the practice',
    context: ZenContext.error,
  ),
  const ZenQuote(
    text: 'Impermanence is the only constant',
    context: ZenContext.error,
  ),
  const ZenQuote(
    text: 'Failure is the teacher of success',
    context: ZenContext.error,
  ),

  // General zen quotes
  const ZenQuote(
    text: 'A calm mind brings inner peace',
    context: ZenContext.general,
  ),
  const ZenQuote(text: 'Every moment is practice', context: ZenContext.general),
  const ZenQuote(
    text: 'In a flower, a universe; in a leaf, enlightenment',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Awareness arises, observe without following',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Originally nothing, where can dust alight?',
    context: ZenContext.general,
  ),
  const ZenQuote(text: 'Ordinary mind is the way', context: ZenContext.general),
  const ZenQuote(
    text: 'Walking is zen, sitting is zen',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Stillness brings clarity, clarity brings wisdom',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Observe all things with equanimity',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'No attachment, no obstruction',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Contentment is true wealth',
    context: ZenContext.general,
  ),
  const ZenQuote(
    text: 'Accept what is, let go of what was',
    context: ZenContext.general,
  ),

  // Number related
  const ZenQuote(
    text: 'Duality in harmony',
    context: ZenContext.calculation,
    trigger: '2',
  ),
  const ZenQuote(
    text: 'Three gives birth to all things',
    context: ZenContext.calculation,
    trigger: '3',
  ),
  const ZenQuote(
    text: 'Four seasons cycle endlessly',
    context: ZenContext.calculation,
    trigger: '4',
  ),
  const ZenQuote(
    text: 'Five elements in balance',
    context: ZenContext.calculation,
    trigger: '5',
  ),
  const ZenQuote(
    text: 'Six senses purified',
    context: ZenContext.calculation,
    trigger: '6',
  ),
  const ZenQuote(
    text: 'Seven treasures of wisdom',
    context: ZenContext.calculation,
    trigger: '7',
  ),
  const ZenQuote(
    text: 'Eightfold path to enlightenment',
    context: ZenContext.calculation,
    trigger: '8',
  ),
  const ZenQuote(
    text: 'Nine returns to one',
    context: ZenContext.calculation,
    trigger: '9',
  ),

  // Special results
  const ZenQuote(
    text: 'Perfect ten',
    context: ZenContext.equals,
    trigger: '10',
  ),
  const ZenQuote(
    text: 'Completion is perfection',
    context: ZenContext.equals,
    trigger: '100',
  ),
  const ZenQuote(
    text: 'A journey of a thousand miles begins with a single step',
    context: ZenContext.equals,
    trigger: '1000',
    author: 'Lao Tzu',
  ),
];
