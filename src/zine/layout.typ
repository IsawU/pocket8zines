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
