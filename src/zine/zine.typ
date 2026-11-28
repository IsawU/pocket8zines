/// Direct zine API.
///
/// Strokes, panels and~linear‑space coordinates:
///
/// ```
///  ┌───────┬───────┬───────┬───────┐ ← (trim stroke)
/// ⁷|      ⁶|      ⁵|      ⁴|      ³|
///  |   6   |   5   |   4   |   3   |
///  |       |       |       |       |
///  ├───────┼──(cut stroke)─┼───────┤ ← (centerline stroke)
///  |⁷     ⁸|⁰      |¹      |²      |³
///  |   7   |   0   |   1   |   2   |
///  |  back | front |       |       |
///  └───────┴───────┴───────┴───────┘
///                          ⬑ (fold stroke)
/// ```

#import "layout.typ"
#import "render.typ": layout-hints, linear-spans

/// Get~the~size of~one~zine panel at~current location in~the~document.
///
/// Returns a~dictionary with~keys `width` and~`height`.
///
/// -> dictionary
#let panel-size() = layout.panel-size-state.get()

/// Create zines from~content.
///
/// Fragments are~laid~out counterclockwise around the~page, from~front to~back.
/// Change the~first panel placed with `start-at`.
///
/// - fragments (arguments): Pass `content` positionally.
/// - start-at (int): Offset the~first panel placed.
/// - stroke (stroke, none): Zine strokes setup. This~can~be:
///   - `none` for~no~strokes.
///   - any `stroke` to~apply it~around all~panels.
///   - `dictionary` where the~above values can~be~assigned to:
///     - `trim` The~outside trim stroke just inside the~page margins.
///     - `fold` The~three short fold lines.
///     - `centerline` The~one long fold line.
///     - `cut` The~line along the~centerline that~should be~cut.
///     - `rest` The~default value for~all of~the~above that~are~not~specified.
/// - strokes-back (bool): Place strokes on~a~second page for~two‑sided printing.
///
/// -> content
#let zine(
  ..fragments,

  start-at: 0,

  strokes-back: false,
  stroke: 0.5pt + black.transparentize(90%),
) = {
  let fragments = fragments.pos()

  // Render zine pages.
  layout.panel-layout(panel-size => {
    let spans = layout.fragments-paged(..fragments, panel-size: panel-size, start: start-at)

    // Place spans.
    linear-spans(panel-size, spans)
  })

  // Render layout hints.
  layout-hints(stroke, back-facing: strokes-back, panel-hints: fragments.len() <= 0)
}
