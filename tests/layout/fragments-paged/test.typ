#import "/src/zine/layout.typ": fragments-paged

#let round-start-span(it) = (
  ..it,
  start: calc.round(it.start, digits: 4),
  span: calc.round(it.span, digits: 4),
)

// Basic layout works.
#assert.eq(
  fragments-paged(
    ..([1], [2], [3]),
    panel-size: (width: 10pt, height: 20pt),
  ).map(round-start-span),
  (
    (start: 0, span: 1, fragment: box(width: 10pt, height: 20pt)[1]),
    (start: 1, span: 1, fragment: box(width: 10pt, height: 20pt)[2]),
    (start: 2, span: 1, fragment: box(width: 10pt, height: 20pt)[3]),
  ).map(round-start-span),
)

// Empty `fragments` returns an empty array.
#assert.eq(
  fragments-paged(
    panel-size: (width: 10pt, height: 20pt),
    start: 3,
  ),
  (),
)

// Failure to pass `panel-size` panics.
#assert-panic(() => fragments-paged([1]))

// More than 8 fragments panics.
#assert-panic(
  () => fragments-paged(
    ..([1], [2], [3], [4], [5], [6], [7], [8], [9]),
    panel-size: (width: 10pt, height: 20pt),
  ),
)

// 8 fragments are laid out as expected.
#assert.eq(
  fragments-paged(
    ..([1], [2], [3], [4], [5], [6], [7], [8]),
    panel-size: (width: 32pt, height: 42pt),
  ).map(round-start-span),
  (
    (start: 0, span: 1, fragment: box(width: 32pt, height: 42pt)[1]),
    (start: 1, span: 1, fragment: box(width: 32pt, height: 42pt)[2]),
    (start: 2, span: 1, fragment: box(width: 32pt, height: 42pt)[3]),
    (start: 3, span: 1, fragment: box(width: 32pt, height: 42pt)[4]),
    (start: 4, span: 1, fragment: box(width: 32pt, height: 42pt)[5]),
    (start: 5, span: 1, fragment: box(width: 32pt, height: 42pt)[6]),
    (start: 6, span: 1, fragment: box(width: 32pt, height: 42pt)[7]),
    (start: 7, span: 1, fragment: box(width: 32pt, height: 42pt)[8]),
  ).map(round-start-span),
)

// Changing `start` shifts all pages.
#assert.eq(
  fragments-paged(
    ..([1], [2], [3], [4], [5], [6], [7], [8]),
    panel-size: (width: 10pt, height: 20pt),
    start: -2.3,
  ).map(round-start-span),
  (
    (start: -2.3, span: 1, fragment: box(width: 10pt, height: 20pt)[1]),
    (start: -1.3, span: 1, fragment: box(width: 10pt, height: 20pt)[2]),
    (start: -0.3, span: 1, fragment: box(width: 10pt, height: 20pt)[3]),
    (start: 0.7, span: 1, fragment: box(width: 10pt, height: 20pt)[4]),
    (start: 1.7, span: 1, fragment: box(width: 10pt, height: 20pt)[5]),
    (start: 2.7, span: 1, fragment: box(width: 10pt, height: 20pt)[6]),
    (start: 3.7, span: 1, fragment: box(width: 10pt, height: 20pt)[7]),
    (start: 4.7, span: 1, fragment: box(width: 10pt, height: 20pt)[8]),
  ).map(round-start-span),
)
