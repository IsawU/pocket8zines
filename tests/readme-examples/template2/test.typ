#import "@preview/pocket8zines:0.1.0": template

#show: template()

/* TEST:SNIP */
#import "@preview/pocket8zines:0.1.0": panel-size

#context page(width: panel-size().width * 2)[
  CENTERFOLD
]
/* TEST:SNIP */
