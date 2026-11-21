// cSpell:ignore CeTZ luma

#import "@preview/cetz:0.5.3"

#set page(
  width: auto,
  height: auto,
  margin: 4pt,
  fill: none,
)

#cetz.canvas({
  import cetz.draw: *

  let r(d) = d / 2
  let d(r) = r * 2

  let dx = 2
  let dy = 2
  let mid-dx = 0.4
  let mid-top-dy = 0.2
  let centerline-dz = 0.2
  let mid-dz = 0.8
  let end-dz = 0.2

  let backside-color = luma(90%)

  let colors = (eastern,) * 6

  group({
    ortho(sorted: false, {
      on-xz({
        merge-path(fill: black.transparentize(95%), stroke: none, {
          line((r(mid-dx), -r(dy)), (0, -r(dy) - mid-top-dy))
          line((), (-r(mid-dx), -r(dy)))
          line((), (-r(dx), -r(dy)))
          line((), (-r(dx) + (end-dz + centerline-dz) * 0.2, 0))
          line((), (-r(dx), r(dy)))
          line((), (-r(mid-dx), r(dy)))
          line((), (0, r(dy) + mid-top-dy))
          line((), (r(mid-dx), r(dy)))
          line((), (r(dx), r(dy)))
          line((), (r(dx) - (end-dz + centerline-dz) * 0.2, 0))
          line((), (r(dx), -r(dy)))
        })

        merge-path(fill: colors.at(3), stroke: none, {
          line((-r(mid-dx), 0, -centerline-dz), (-r(mid-dx), r(dy)))
          line((), (-r(dx), r(dy), -end-dz))
          line((), (-r(dx), 0, -end-dz - centerline-dz))
        })

        merge-path(fill: colors.at(0), stroke: none, {
          line((-r(mid-dx), 0, -centerline-dz), (-r(mid-dx), -r(dy)))
          line((), (-r(dx), -r(dy), -end-dz))
          line((), (-r(dx), 0, -end-dz - centerline-dz))
        })

        merge-path({
          line((-r(mid-dx), 0, -centerline-dz), (-r(mid-dx), r(dy)))
          line((), (-r(dx), r(dy), -end-dz))
          line((), (-r(dx), 0, -end-dz - centerline-dz))
          line((), (-r(dx), -r(dy), -end-dz))
          line((), (-r(mid-dx), -r(dy)))
        })

        merge-path(fill: backside-color, stroke: none, {
          line((-r(mid-dx), 0, -centerline-dz), (0, mid-top-dy, -mid-dz - centerline-dz))
          line((), (0, r(dy) + mid-top-dy, -mid-dz))
          line((), (-r(mid-dx), r(dy)))
        })

        merge-path(fill: backside-color, stroke: none, {
          line((-r(mid-dx), 0, -centerline-dz), (0, -mid-top-dy, -mid-dz - centerline-dz))
          line((), (0, -r(dy) - mid-top-dy, -mid-dz))
          line((), (-r(mid-dx), -r(dy)))
        })

        line((0, -mid-top-dy, -mid-dz - centerline-dz), (-r(mid-dx), 0, -centerline-dz))
        line((), (-r(dx), 0, -end-dz - centerline-dz))
        line((-r(mid-dx), 0, -centerline-dz), (-r(mid-dx), -r(dy)))

        line((-r(mid-dx), 0, -centerline-dz), (-r(mid-dx), r(dy)))
        line((), (0, r(dy) + mid-top-dy, -mid-dz))

        merge-path(fill: colors.at(4), stroke: none, {
          line((r(mid-dx), 0, -centerline-dz), (0, mid-top-dy, -mid-dz - centerline-dz))
          line((), (0, r(dy) + mid-top-dy, -mid-dz))
          line((), (r(mid-dx), r(dy)))
        })

        merge-path(fill: colors.at(1), stroke: none, {
          line((r(mid-dx), 0, -centerline-dz), (0, -mid-top-dy, -mid-dz - centerline-dz))
          line((), (0, -r(dy) - mid-top-dy, -mid-dz))
          line((), (r(mid-dx), -r(dy)))
        })

        merge-path(fill: colors.at(5), stroke: none, {
          line((r(mid-dx), 0, -centerline-dz), (r(dx), 0, -end-dz - centerline-dz))
          line((), (r(dx), r(dy), -end-dz))
          line((), (r(mid-dx), r(dy)))
        })

        merge-path(fill: colors.at(2), stroke: none, {
          line((r(mid-dx), 0, -centerline-dz), (r(dx), 0, -end-dz - centerline-dz))
          line((), (r(dx), -r(dy), -end-dz))
          line((), (r(mid-dx), -r(dy)))
        })

        merge-path(close: true, {
          line((r(mid-dx), -r(dy)), (0, -r(dy) - mid-top-dy, -mid-dz))
          line((), (0, -mid-top-dy, -mid-dz - centerline-dz))
          line((), (r(mid-dx), 0, -centerline-dz))
          line((), (0, mid-top-dy, -mid-dz - centerline-dz))
          line((), (0, r(dy) + mid-top-dy, -mid-dz))
          line((), (r(mid-dx), r(dy)))

          line((), (r(dx), r(dy), -end-dz))
          line((), (r(dx), 0, -end-dz - centerline-dz))
          line((), (r(dx), -r(dy), -end-dz))
          line((), (r(mid-dx), -r(dy)))
        })

        merge-path(join: false, {
          line((r(dx), 0, -end-dz - centerline-dz), (r(mid-dx), 0, -centerline-dz))
          line((), (r(mid-dx), -r(dy)))
          line((r(mid-dx), 0, -centerline-dz), (r(mid-dx), r(dy)))
        })
      })
    })

    content((0.6, -0.2), anchor: "north-west", text(size: 3em)[pocket8zines])
  })

  line((-1.5, 1.45), (rel: (x: 8.3)), stroke: 1pt + black)
  line((-1.5, -1.5), (rel: (x: 8.3)), stroke: 1pt + black)
})
