#import "/src/zine/render.typ": decode-stroke-argument

// Single value is applied to all strokes.
#assert.eq(
  decode-stroke-argument(red),
  (trim: red, fold: red, centerline: red, cut: red),
)

// Single `none` is applied to all.
#assert.eq(
  decode-stroke-argument(none),
  (trim: none, fold: none, centerline: none, cut: none),
)

// Empty dictionary applies `none` to all strokes.
#assert.eq(
  decode-stroke-argument((:)),
  (trim: none, fold: none, centerline: none, cut: none),
)

// Dictionary parameter `rest` is applied to all.
#assert.eq(
  decode-stroke-argument((rest: green)),
  (trim: green, fold: green, centerline: green, cut: green),
)

// Dictionary parameters map properly and `rest` has no effect if all are specified.
#assert.eq(
  decode-stroke-argument((trim: red, fold: green, centerline: blue, cut: yellow, rest: black)),
  (trim: red, fold: green, centerline: blue, cut: yellow),
)

// Dictionary parameter `rest` does not apply to explicitly `none` strokes.
#assert.eq(
  decode-stroke-argument((trim: none, fold: none, centerline: none, cut: none, rest: black)),
  (trim: none, fold: none, centerline: none, cut: none),
)
