#import "/src/pdf.typ"

// Find after works.
#assert.eq(pdf.find(bytes("test123"), 0, bytes("12")), (start: 4, end: 6))
#assert.eq(pdf.find(bytes("test123"), 4, bytes("12")), (start: 4, end: 6))
#assert.eq(pdf.find(bytes("test123"), 0, bytes("tes")), (start: 0, end: 3))
#assert.eq(pdf.find(bytes("test123"), 5, bytes("23")), (start: 5, end: 7))
#assert.eq(pdf.find(bytes("test123"), 4, bytes("12")), (start: 4, end: 6))
#assert.eq(pdf.find(bytes("test123"), 0, bytes("t123")), (start: 3, end: 7))
#assert.eq(pdf.find(bytes("test1te23"), 0, bytes("te")), (start: 0, end: 2))
#assert.eq(pdf.find(bytes("test1te23"), 1, bytes("te")), (start: 5, end: 7))
#assert.eq(pdf.find(bytes("test123"), 0, bytes("what")), none)
#assert.eq(pdf.find(bytes("test123"), 1, bytes("test")), none)

// Find before works.
#assert.eq(pdf.find(bytes("test123"), 2, bytes("te"), direction: btt), (start: 0, end: 2))
#assert.eq(pdf.find(bytes("test123"), 3, bytes("es"), direction: btt), (start: 1, end: 3))
#assert.eq(pdf.find(bytes("test123"), 7, bytes("123"), direction: btt), (start: 4, end: 7))
#assert.eq(pdf.find(bytes("test123"), 7, bytes("not"), direction: btt), none)
#assert.eq(pdf.find(bytes("test123"), 6, bytes("123"), direction: btt), none)

// Finding dictionary around range works.
#assert.eq(pdf.find-dictionary-around(bytes("<<a>>"), 2, 3), (start: 0, end: 5))
#assert.eq(pdf.find-dictionary-around(bytes(" <<a>> "), 3, 4), (start: 1, end: 6))
#assert.eq(pdf.find-dictionary-around(bytes("<<test /Pages test>>"), 7, 13), (start: 0, end: 20))
#assert.eq(pdf.find-dictionary-around(bytes(" <<test /Pages test>> "), 8, 14), (start: 1, end: 21))
#assert.eq(pdf.find-dictionary-around(bytes("<</Pages>>"), 2, 8), (start: 0, end: 10))
#assert.eq(pdf.find-dictionary-around(bytes(" <</Pages>> "), 3, 9), (start: 1, end: 11))
#assert.eq(pdf.find-dictionary-around(bytes("<<test>><</Pages>>"), 10, 16), (start: 8, end: 18))
#assert.eq(pdf.find-dictionary-around(bytes("<</Pages>><<test>>"), 2, 8), (start: 0, end: 10))
#assert.eq(pdf.find-dictionary-around(bytes(">>/Pages<<"), 2, 8), none)
#assert.eq(pdf.find-dictionary-around(bytes("<<>>/Pages<<"), 4, 10), none)
#assert.eq(pdf.find-dictionary-around(bytes("<</Pages>"), 2, 8), none)
