// cSpell:ignore CeTZ luma

#import "@preview/cetz:0.5.3"

#set page(
  width: auto,
  height: auto,
  margin: 5mm,
  fill: none,
)

#let front-color = yellow
#let back-color = luma(95%)
#let default-stroke = (thickness: 1pt, cap: "round", join: "round")
#let dashed-stroke = (..default-stroke, thickness: 0.5pt, dash: (0pt, 2pt))
#let fold-stroke = (..default-stroke, thickness: 0.5pt)
#let cut-stroke = (..default-stroke, thickness: 2pt, paint: red, dash: (4pt, 4pt))
#let instruction-stroke = (..default-stroke, thickness: 3 * default-stroke.thickness)
#let instruction-mark = (symbol: "def")
#let reg-mark() = {
  import cetz.draw: *

  register-mark("def", style => {
    line((0, 0), (.2, .5), (-.2, .5), close: true, fill: black, stroke: none)

    anchor("tip", (0, 0))
    anchor("base", (0, .5))
  })
}

#let page = (width: 2 * 2.97, height: 2 * 2.1)

#grid(
  columns: 5,
  align: center + horizon,
  gutter: 10mm,

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    ortho(sorted: false, {
      on-xz({
        rect(name: "page", (), (rel: (page.width, page.height)), fill: front-color)
        line("page.north", "page.south", stroke: dashed-stroke)

        translate(x: 0.5 * page.width, y: page.height)
        rotate(x: 90deg)
        arc(
          (0, 0.1 * page.height),
          anchor: "origin",
          start: -180deg,
          delta: -180deg,
          radius: 0.3 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((40, 0))
    ortho(sorted: false, {
      on-xz({
        rect(name: "page", (), (rel: (0.5 * page.width, page.height)), fill: back-color)
        line("page.north", "page.south", stroke: dashed-stroke)

        rotate(y: 5deg)
        rect(name: "page", (0, 0), (rel: (0.5 * page.width, page.height)), fill: front-color)
        line("page.north", "page.south", stroke: dashed-stroke)

        rotate(x: 90deg)
        translate(x: 0.25 * page.width)
        arc(
          (0, -0.1 * page.height),
          anchor: "origin",
          start: 0deg,
          delta: -180deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((30, 0))
    ortho(sorted: false, {
      on-xz({
        rect((), (rel: (-0.25 * page.width, page.height)), fill: front-color)

        rotate(y: -5deg)
        rect((0, 0), (rel: (-0.25 * page.width, page.height)), fill: back-color)

        rotate(y: -5deg)
        rect(name: "page", (0, 0), (rel: (-0.25 * page.width, page.height)), fill: front-color)
        line("page.east", "page.west", stroke: dashed-stroke)

        translate(y: 0.5 * page.height)
        rotate(x: 90deg)
        translate(x: -0.25 * page.width)
        rotate(y: -90deg)
        rotate(x: -5deg)
        arc(
          (0, -0.1 * page.height),
          anchor: "origin",
          start: -180deg,
          delta: 180deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        rect((), (rel: (0.25 * page.width, -0.5 * page.height)), fill: front-color)

        rotate(x: 20deg)
        rect((0, 0), (rel: (0.25 * page.width, -0.5 * page.height)), fill: front-color)

        rotate(y: -90deg)
        arc(
          (-0.1 * page.height, 0),
          anchor: "origin",
          start: -90deg,
          delta: -160deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        rotate(y: -15deg)
        rect(
          name: "page1",
          (),
          (rel: (-0.25 * page.width, -0.5 * page.height)),
          fill: front-color,
          stroke: none,
        )

        rotate(x: -10deg)
        rotate(y: 10deg)
        rect((0, 0), (rel: (-0.25 * page.width, 0.5 * page.height)), fill: front-color)

        rotate(y: -5deg)
        rect((0, 0), (rel: (-0.25 * page.width, 0.5 * page.height)), fill: back-color)

        rotate(y: -5deg)
        rect(
          name: "page2",
          (0, 0),
          (rel: (-0.25 * page.width, 0.5 * page.height)),
          fill: front-color,
          stroke: none,
        )

        line(
          "page1.north-east",
          "page1.south-east",
          "page1.south-west",
          "page1.north-west",
          "page2.north-west",
          "page2.north-east",
          close: true,
        )
        line("page1.north-east", "page1.north-west", stroke: fold-stroke)

        rotate(x: 100deg)
        translate(z: 0.5 * page.height)
        arc(
          (0, -0.1 * page.height),
          anchor: "origin",
          start: -180deg,
          delta: 160deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        rect(
          name: "page1",
          (),
          (rel: (0.25 * page.width, page.height)),
          fill: back-color,
          stroke: none,
        )
        line("page1.east", "page1.west", stroke: fold-stroke)

        scope({
          translate(x: 0.25 * page.width)
          rotate(y: 20deg)
          rect(
            name: "page2",
            (0, 0),
            (rel: (0.25 * page.width, page.height)),
            fill: back-color,
            stroke: none,
          )
          line("page2.east", "page2.west", stroke: fold-stroke)

          line(
            "page1.north-west",
            "page1.north-east",
            "page2.north-east",
            "page2.south-east",
            "page1.south-east",
            "page1.south-west",
          )
          line("page1.north-east", "page1.south-east", stroke: fold-stroke)
        })

        scope({
          rotate(y: 5deg)
          rect((0, 0), (rel: (0.25 * page.width, page.height)), fill: front-color)

          scope({
            translate(x: 0.25 * page.width)
            rotate(y: -20deg)
            rect(name: "page", (0, 0), (rel: (-0.25 * page.width, page.height)), fill: back-color)
            line("page.east", "page.west", stroke: fold-stroke)
          })
        })

        rotate(x: 90deg)
        translate(x: 0.25 * page.width)
        arc(
          (0, -0.1 * page.height),
          anchor: "origin",
          start: 200deg,
          delta: 70deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
        translate(z: -page.height)
        arc(
          (0, 0.1 * page.height),
          anchor: "origin",
          start: -10deg,
          delta: 120deg,
          radius: 0.25 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        let handle = (0.09 * page.height, -0.5 * page.height)
        let handle-d = (0.05 * page.height, 0.12 * page.height)
        let tip = (-0.12 * page.height, 0.2 * page.height)
        let tip-d = (x: 0.03 * page.height, y: 0.04 * page.height)

        scope({
          translate(y: 0.5 * page.height)
          rotate(x: 90deg)
          circle(name: "handle", handle, radius: handle-d, stroke: default-stroke.thickness * 3)
          line(
            (element: "handle", point: tip, solution: 1),
            tip,
            (rel: tip-d),
            (name: "handle", anchor: 110deg),
            fill: black,
            stroke: none,
          )
        })

        scope({
          rotate(y: 85deg)

          scope({
            translate(x: -0.25 * page.width)
            rotate(y: -62deg)
            rect((0, 0), (rel: (-0.25 * page.width, page.height)), fill: front-color)
          })

          rect((0, 0), (rel: (-0.25 * page.width, page.height)), fill: back-color)
        })

        scope({
          rotate(y: 95deg)
          rect(
            name: "page1",
            (0, 0),
            (rel: (-0.25 * page.width, page.height)),
            fill: front-color,
            stroke: none,
          )
          line("page1.east", "page1.west", stroke: fold-stroke)

          translate(x: -0.25 * page.width)
          rotate(y: 62deg)
          rect(
            name: "page2",
            (0, 0),
            (rel: (-0.25 * page.width, page.height)),
            fill: front-color,
            stroke: none,
          )
          line("page2.east", "page2.west", stroke: fold-stroke)

          line(
            "page1.south-east",
            "page1.south-west",
            "page2.south-west",
            "page2.north-west",
            "page2.north-east",
            "page1.north-east",
            close: true,
          )

          line("page2.north-east", "page2.south-east", stroke: fold-stroke)

          line("page1.east", "page1.west", stroke: cut-stroke)
        })

        scope({
          translate(y: 0.5 * page.height)
          rotate(x: 90deg)
          rotate(y: 180deg)
          circle(name: "handle", handle, radius: handle-d, stroke: 3 * default-stroke.thickness)
          line(
            (element: "handle", point: tip, solution: 1),
            tip,
            (rel: tip-d),
            (name: "handle", anchor: 110deg),
            fill: black,
            stroke: none,
          )
        })
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        let open-angle = 35deg
        let open2-angle = 80deg
        let width = 0.25 * page.width
        let height = 0.5 * page.height

        rotate(x: 0.5 * open-angle)
        rect(name: "page1", (0, 0), (width, height), fill: front-color, stroke: none)

        scope({
          translate(x: width)
          rotate(y: open2-angle)
          rect((0, 0), (width, height), fill: back-color)
        })

        rotate(x: -open-angle)
        rect(name: "page2", (0, 0), (width, -height), fill: front-color, stroke: none)

        line(
          "page2.south-east",
          "page2.south-west",
          "page2.north-west",
          "page1.north-west",
          "page1.north-east",
        )
        line("page2.north-west", "page2.north-east", stroke: fold-stroke)

        translate(x: width)
        rotate(y: open2-angle)
        rect((0, 0), (width, -height), fill: back-color)
        translate(x: width)
        rotate(y: -2 * open2-angle)
        rect(name: "page1", (0, 0), (width, -height), fill: front-color, stroke: none)

        scope({
          translate(y: -0.5 * page.height)
          rotate(y: open2-angle - 90deg)
          translate(x: 0.25 * page.width)
          arc(
            (0, -0.1 * page.height),
            anchor: "origin",
            start: 180deg,
            delta: 90deg,
            radius: 0.3 * page.height,
            stroke: instruction-stroke,
            mark: (end: instruction-mark),
          )
        })

        translate(x: width)
        rotate(y: open2-angle)
        rect(name: "page2", (0, 0), (width, -height), fill: front-color, stroke: none)
        rotate(x: open-angle)
        rect(name: "page3", (0, 0), (width, height), fill: front-color, stroke: none)
        rotate(y: -open2-angle)
        rect(name: "page4", (0, 0), (-width, height), fill: front-color, stroke: none)

        line(
          "page1.south-west",
          "page1.south-east",
          "page2.south-east",
          "page2.north-east",
          "page3.north-east",
          "page3.north-west",
          "page4.north-west",
          "page4.south-west",
          "page4.south-east",
          "page1.north-west",
          close: true,
        )
        line("page2.south-west", "page2.north-west", "page3.north-west", stroke: fold-stroke)
        line("page2.north-west", "page2.north-east", stroke: fold-stroke)

        translate(x: -0.25 * page.width)
        translate(y: 0.5 * page.height)
        rotate(y: open2-angle - 90deg)
        translate(x: 0.25 * page.width)
        arc(
          (0, 0.1 * page.height),
          anchor: "origin",
          start: 180deg,
          delta: -90deg,
          radius: 0.3 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    reg-mark()

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        let open-angle = 170deg
        let open2-angle = 85.1deg
        let width = 0.25 * page.width
        let height = 0.5 * page.height

        rotate(x: 0.5 * open-angle)
        rect((0, 0), (width, height), fill: front-color)

        scope({
          rotate(x: -90deg)
          translate(x: width)
          arc(
            (0, -0.1 * page.height),
            anchor: "origin",
            start: 180deg,
            delta: 150deg,
            radius: (0.4 * page.height, 0.45 * page.height),
            stroke: instruction-stroke,
            mark: (end: instruction-mark),
          )
        })

        scope({
          translate(x: width)
          rotate(y: open2-angle)
          rect((0, 0), (width, height), fill: back-color)
        })

        rotate(x: -open-angle)
        translate(x: width)
        rotate(y: open2-angle)
        rect((0, 0), (width, -height), fill: back-color)
        translate(x: width)
        rotate(y: -2 * open2-angle)
        rect((0, 0), (width, -height), fill: front-color)
        translate(x: width)
        rotate(y: open2-angle)
        rect((0, 0), (width, -height), fill: back-color)
        rotate(x: open-angle)
        rect(name: "page1", (0, 0), (width, height), fill: front-color, stroke: none)
        rotate(y: -open2-angle)
        rect(name: "page2", (0, 0), (-width, height), fill: front-color, stroke: none)

        line(
          "page1.north-west",
          "page1.north-east",
          "page1.south-east",
          "page1.south-west",
          "page2.south-west",
          "page2.north-west",
          close: true,
        )
        line("page1.south-west", "page1.north-west", stroke: fold-stroke)

        translate(y: 0.5 * page.height)
        rotate(x: -90deg)
        arc(
          (0, 0.1 * page.height),
          anchor: "origin",
          start: 180deg,
          delta: -70deg,
          radius: 0.3 * page.height,
          stroke: instruction-stroke,
          mark: (end: instruction-mark),
        )
      })
    })
  }),

  cetz.canvas({
    import cetz.draw: *

    set-style(stroke: default-stroke)
    scale(2)

    translate((20, 0))
    ortho(sorted: false, {
      on-xz({
        rotate(x: 90deg)
        translate(x: 0.25 * page.width)
        rotate(y: -30deg)
        scope({
          rotate(x: 5deg)
          rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: back-color)
        })
        rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: front-color)

        rotate(y: 20deg)
        rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: front-color)

        rotate(y: 20deg)
        scope({
          rotate(x: 5deg)
          rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: back-color)
        })
        rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: front-color)

        rotate(y: 20deg)
        rect((0, 0), (0.25 * page.width, 0.5 * page.height), fill: front-color)
      })
    })
  }),
)
