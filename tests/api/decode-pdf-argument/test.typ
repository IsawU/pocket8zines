#import "/src/preview.typ": decode-pdf-argument

// Default result.
#assert.eq(
  decode-pdf-argument(none),
  (path: none, fit: none, start: 2, pages: 0),
)

// Default with `strokes-back`.
#assert.eq(
  decode-pdf-argument(none, strokes-back: true),
  (path: none, fit: none, start: 3, pages: 0),
)

// Short form default matches long form.
#assert.eq(
  decode-pdf-argument(none),
  decode-pdf-argument((:)),
)

// Short form default matches long form with `strokes-back`.
#assert.eq(
  decode-pdf-argument(none, strokes-back: true),
  decode-pdf-argument((:), strokes-back: true),
)

// Specifying `pages` skips automatic page count detection.
#assert.eq(
  decode-pdf-argument((path: path("test.pdf"), pages: 12)),
  (path: path("test.pdf"), fit: none, start: 2, pages: 12),
)

// `strokes-back` does not override `start`.
#assert.eq(
  decode-pdf-argument((path: none, start: 1), strokes-back: true),
  (path: none, fit: none, start: 1, pages: 0),
)

// `fit` propagates to the result.
#assert.eq(
  decode-pdf-argument((fit: "cover")),
  (path: none, fit: "cover", start: 2, pages: 0),
)
