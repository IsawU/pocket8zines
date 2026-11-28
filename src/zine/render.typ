/// Utilities to~render zines.

#import "layout.typ": linear-to-cartesian

/// Decode `stroke` argument to~individual strokes.
#let decode-stroke-argument(value) = {
  if type(value) != dictionary { return decode-stroke-argument((rest: value)) }

  let get-value(name) = value.at(name, default: value.at("rest", default: none))
  return (
    trim: get-value("trim"),
    fold: get-value("fold"),
    centerline: get-value("centerline"),
    cut: get-value("cut"),
  )
}

/// Render zine layout hints.
#let layout-hints(stroke, back-facing: false, panel-hints: false) = {
  let strokes = decode-stroke-argument(stroke)

  let hint(panel) = align(
    center + horizon,
    text(
      size: 3em,
      if panel == 0 { "FRONT" }
      else if panel == 7 { "BACK" }
      else { str(panel) },
    ),
  )

  let result = grid(
    columns: (1fr,) * 4,
    rows: (1fr,) * 2,

    grid.hline(y: 0, stroke: strokes.trim),
    grid.hline(y: 1, start: 0, end: 1, stroke: strokes.centerline),
    grid.hline(y: 1, start: 1, end: 3, stroke: strokes.cut),
    grid.hline(y: 1, start: 3, stroke: strokes.centerline),
    grid.hline(y: 2, stroke: strokes.trim),

    grid.vline(x: 0, stroke: strokes.trim),
    grid.vline(x: 1, stroke: strokes.fold),
    grid.vline(x: 2, stroke: strokes.fold),
    grid.vline(x: 3, stroke: strokes.fold),
    grid.vline(x: 4, stroke: strokes.trim),

    // Render panel hints.
    ..if panel-hints {
      (range(8).map(i => hint(i)) * 2)
        .slice(3, 11)
        .chunks(4)
        .enumerate()
        .map(((i, v)) => if i == 0 { v.rev() } else { v })
        .join()
    },
  )

  if back-facing { page(result) } else { place(result) }
}

/// Place spans from~linear‑space to~cartesian.
#let linear-spans(panel-size, spans) = {
  for span in spans {
    let cartesian = linear-to-cartesian(span.start)
    let width = span.span * panel-size.width

    place(
      dx: cartesian.x * panel-size.width - if cartesian.y == 0 { width } else { 0pt },
      dy: cartesian.y * panel-size.height,
      rotate(
        if cartesian.y == 0 { 180deg } else { 0deg },
        box(
          width: width,
          height: panel-size.height,
          clip: true,
          place(
            dx: -span.skip * panel-size.width,
            box(
              width: span.fragment-size.width,
              height: span.fragment-size.height,
              span.fragment,
            ),
          ),
        ),
      ),
    )
  }
}
