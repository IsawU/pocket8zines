#import "/src/zine/layout.typ": fragments-continuous

#let round-start-span(it) = (
  ..it,
  start: calc.round(it.start, digits: 4),
  span: calc.round(it.span, digits: 4),
)

// `ltr` layout works.
#context assert.eq(
  fragments-continuous(
    ..(box(width: 12pt)[1], box(width: 16pt)[2], box(width: 8pt)[3]),
    direction: ltr,
    panel-size: (width: 10pt, height: 20pt),
  ).map(round-start-span),
  (
    (start: 0, span: 12pt / 10pt, fragment: box(width: 12pt)[1]),
    (start: 0 + 12pt / 10pt, span: 16pt / 10pt, fragment: box(width: 16pt)[2]),
    (start: 0 + 12pt / 10pt + 16pt / 10pt, span: 8pt / 10pt, fragment: box(width: 8pt)[3]),
  ).map(round-start-span),
)

// `rtl` layout works.
#context assert.eq(
  fragments-continuous(
    ..(box(width: 12pt)[1], box(width: 16pt)[2], box(width: 8pt)[3]),
    direction: rtl,
    panel-size: (width: 10pt, height: 20pt),
  ).map(round-start-span),
  (
    (start: 0, span: 12pt / 10pt, fragment: box(width: 12pt)[1]),
    (start: 0 + 12pt / 10pt, span: 16pt / 10pt, fragment: box(width: 16pt)[2]),
    (start: 0 + 12pt / 10pt + 16pt / 10pt, span: 8pt / 10pt, fragment: box(width: 8pt)[3]),
  ).map(round-start-span),
)

// `ttb` layout works.
#context assert.eq(
  fragments-continuous(
    ..(box(height: 12pt)[1], box(height: 16pt)[2], box(height: 8pt)[3]),
    direction: ttb,
    panel-size: (width: 20pt, height: 10pt),
  ).map(round-start-span),
  (
    (start: 0, span: 12pt / 10pt, fragment: box(height: 12pt)[1]),
    (start: 0 + 12pt / 10pt, span: 16pt / 10pt, fragment: box(height: 16pt)[2]),
    (start: 0 + 12pt / 10pt + 16pt / 10pt, span: 8pt / 10pt, fragment: box(height: 8pt)[3]),
  ).map(round-start-span),
)

// `btt` layout works.
#context assert.eq(
  fragments-continuous(
    ..(box(height: 12pt)[1], box(height: 16pt)[2], box(height: 8pt)[3]),
    direction: btt,
    panel-size: (width: 20pt, height: 10pt),
  ).map(round-start-span),
  (
    (start: 0, span: 12pt / 10pt, fragment: box(height: 12pt)[1]),
    (start: 0 + 12pt / 10pt, span: 16pt / 10pt, fragment: box(height: 16pt)[2]),
    (start: 0 + 12pt / 10pt + 16pt / 10pt, span: 8pt / 10pt, fragment: box(height: 8pt)[3]),
  ).map(round-start-span),
)

// Empty `fragments` returns an empty array.
#context assert.eq(
  fragments-continuous(
    direction: ltr,
    panel-size: (width: 10pt, height: 20pt),
  ),
  (),
)

// Failure to pass `panel-size` panics.
#context assert-panic(() => fragments-continuous([1]))

// Excess is trimmed.
#context assert.eq(
  fragments-continuous(
    ..(box(width: 60pt)[1], box(width: 30pt)[2]),
    direction: ltr,
    panel-size: (width: 10pt, height: 20pt),
  ).map(round-start-span),
  (
    (start: 0, span: 6, fragment: box(width: 60pt)[1]),
    (start: 6, span: 2 /* instead of 3 */, fragment: box(width: 30pt)[2]),
  ).map(round-start-span),
)

// Changing `start` shifts all pages.
#context assert.eq(
  fragments-continuous(
    ..(box(width: 24pt)[1], box(width: 12pt)[2], box(width: 32pt)[3]),
    direction: ltr,
    panel-size: (width: 30pt, height: 15pt),
    start: -1.4,
  ).map(round-start-span),
  (
    (start: -1.4, span: 24pt / 30pt, fragment: box(width: 24pt)[1]),
    (start: -1.4 + 24pt / 30pt, span: 12pt / 30pt, fragment: box(width: 12pt)[2]),
    (start: -1.4 + 24pt / 30pt + 12pt / 30pt, span: 32pt / 30pt, fragment: box(width: 32pt)[3]),
  ).map(round-start-span),
)
