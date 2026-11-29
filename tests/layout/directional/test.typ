#import "/src/zine/layout.typ": directional

#let args = arguments(ltr: 1, rtl: 2, ttb: 3, btt: 4, rest: 5)
#assert.eq(directional(ltr, ..args), 1)
#assert.eq(directional(rtl, ..args), 2)
#assert.eq(directional(ttb, ..args), 3)
#assert.eq(directional(btt, ..args), 4)

#let args = arguments(horizontal: 1, vertical: 2, rest: 3)
#assert.eq(directional(ltr, ..args), 1)
#assert.eq(directional(rtl, ..args), 1)
#assert.eq(directional(ttb, ..args), 2)
#assert.eq(directional(btt, ..args), 2)

#assert.eq(directional(ltr, rest: 1), 1)
#assert.eq(directional(rtl, rest: 1), 1)
#assert.eq(directional(ttb, rest: 1), 1)
#assert.eq(directional(btt, rest: 1), 1)
