#import "/src/preview.typ": decode-pdf-argument

// Default result.
#assert.eq(
  decode-pdf-argument(none),
  (path: none, start: 2, pages: 0),
)

// Default with `strokes-back`.
#assert.eq(
  decode-pdf-argument(none, strokes-back: true),
  (path: none, start: 3, pages: 0),
)

// Short form default matches long form.
#assert.eq(
  decode-pdf-argument(none),
  decode-pdf-argument((:)),
)

// Short form default matches long form with `strokes-back`.
#assert.eq(
  decode-pdf-argument(none, strokes-back: true),
  decode-pdf-argument((path: none), strokes-back: true),
)

// Specifying `pages` skips automatic page count detection.
#assert.eq(
  decode-pdf-argument((path: path("test.pdf"), pages: 12)),
  (path: path("test.pdf"), start: 2, pages: 12),
)

// `strokes-back` does not override `start`.
#assert.eq(
  decode-pdf-argument((path: none, start: 1), strokes-back: true),
  (path: none, start: 1, pages: 0),
)
