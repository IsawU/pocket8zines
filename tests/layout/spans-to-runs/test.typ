#import "/src/zine/layout.typ": spans-to-runs

#let round-start-span(it) = (
  ..it,
  start: calc.round(it.start, digits: 4),
  span: calc.round(it.span, digits: 4),
)

// Empty `spans` returns empty runs.
#assert.eq(
  spans-to-runs(()),
  ((), ()),
)

// Panel 7 is placed at front of first run.
#assert.eq(
  spans-to-runs((
    (start: 0, span: 3, fragment: 1),
    (start: 3, span: 4, fragment: 2),
    (start: 7, span: 1, fragment: 3),
  )),
  (
    (
      (start: 0, span: 1, fragment: 3),
      (start: 1, span: 3, fragment: 1),
    ),
    (
      (start: 4, span: 4, fragment: 2),
    ),
  ),
)

// Fragments spanning seams appear in both runs.
#assert.eq(
  spans-to-runs((
    (start: 0, span: 2, fragment: 1),
    (start: 2, span: 2, fragment: 2),
    (start: 4, span: 2, fragment: 3),
    (start: 6, span: 2, fragment: 4),
  )),
  (
    (
      (start: -1, span: 2, fragment: 4),
      (start: 1, span: 2, fragment: 1),
      (start: 3, span: 2, fragment: 2),
    ),
    (
      (start: 3, span: 2, fragment: 2),
      (start: 5, span: 2, fragment: 3),
      (start: 7, span: 2, fragment: 4),
    ),
  ),
)

// Sparse spans get placed correctly in runs.
#assert.eq(
  spans-to-runs((
    (start: 0, span: 2, fragment: 1),
    (start: 4, span: 2, fragment: 2),
  )),
  (
    (
      (start: 1, span: 2, fragment: 1),
    ),
    (
      (start: 5, span: 2, fragment: 2),
    ),
  ),
)

// Floating point starts work.
#assert.eq(
  spans-to-runs((
    (start: 0.3, span: 2, fragment: 1),
    (start: 2.3, span: 2, fragment: 2),
    (start: 4.3, span: 2, fragment: 3),
    (start: 6.3, span: 2, fragment: 4),
  )).map(run => run.map(round-start-span)),
  (
    (
      (start: -0.7, span: 2, fragment: 4),
      (start: 1.3, span: 2, fragment: 1),
      (start: 3.3, span: 2, fragment: 2),
    ),
    (
      (start: 3.3, span: 2, fragment: 2),
      (start: 5.3, span: 2, fragment: 3),
      (start: 7.3, span: 2, fragment: 4),
    ),
  ).map(run => run.map(round-start-span)),
)
