/// Layout utilities for~zines.

#let panel-size-state = state("8zines-panel-size", (width: 0pt, height: 0pt))

/// Custom `layout` that~provides panel size of~a~zine laid~out inside parent container.
#let panel-layout(fn) = layout(size => {
  let panel-size = (
    width: size.width / 4,
    height: size.height / 2,
  )

  panel-size-state.update(_ => panel-size)

  fn(panel-size)
})

/// Convert linear panel position (0..8) to~cartesian coordinates on~the~page (x: 0..4, y: 0..2).
#let linear-to-cartesian(position) = {
  let position = calc.rem(calc.rem(position, 8) + 8, 8)

  let y = if position >= 3 and position < 7 { 0 } else { 1 }
  let x = (
    if position < 3 { position + 1 }
    else if position < 7 { 7 - position }
    else { position - 7 }
  )

  return (x: x, y: y)
}

/// Wrap fragments with~panel-sized boxes and~lay~them~out around~the~page in~linear‑space.
#let fragments-paged(..fragments, panel-size: none, start: 0) = {
  assert(panel-size != none)

  let fragments = fragments.pos()
  assert(
    fragments.len() <= 8,
    message: "Pass at most 8 fragments. " + str(fragments.len()) + " were given.",
  )

  let end = start + 8

  return fragments
    .enumerate()
    .map(((i, fragment)) => (
      start: start + i,
      span: 1,
      skip: 0,
      fragment: box(width: panel-size.width, height: panel-size.height, fragment),
      fragment-size: measure(fragment),
    ))
}

/// Lay~fragments~out on~a~continuous roll and~wind~that around the~page in~linear‑space.
#let fragments-continuous(..fragments, panel-size: none, start: 0) = {
  assert(panel-size != none)
  let fragments = fragments.pos()

  let end = start + 8

  return fragments
    // Lay out fragments on a continuous roll.
    .fold((start, ()), ((start, roll), it) => {
      let fragment-size = measure(it)
      let span = fragment-size.width / panel-size.width
      return (
        start + span,
        (..roll, (start: start, span: span, fragment: it, fragment-size: fragment-size)),
      )
    })
    .at(1)
    // Trim the excess.
    .filter(it => it.start < end)
    .map(it => (..it, span: calc.min(end, it.start + it.span) - it.start))
    // Split at seams.
    .map(it => {
      let start = it.start

      // TODO: Improve this.
      let seam3 = calc.floor(start / 8) * 8 + 3
      let seam7 = seam3 + 4
      let seam32 = seam3 + 8

      let cut3 = start < seam3 and start + it.span > seam3
      let cut7 = start < seam7 and start + it.span > seam7
      let cut32 = start < seam32 and start + it.span > seam32

      let span = (
        if cut3 { seam3 - start } else if cut7 { seam7 - start } else if cut32 {
          seam32 - start
        } else { it.span }
      )

      return (
        (..it, start: start, span: span, skip: 0),
        ..if cut3 {
          ((..it, start: seam3, span: it.span - (seam3 - start), skip: (seam3 - start)),)
        },
        ..if cut7 {
          ((..it, start: seam7, span: it.span - (seam7 - start), skip: (seam7 - start)),)
        },
        ..if cut32 {
          ((..it, start: seam32, span: it.span - calc.abs(seam32 - start), skip: (seam32 - start)),)
        },
      )
    })
    .join(default: ())
}
