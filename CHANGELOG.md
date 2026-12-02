# Change Logs

## v0.0.7

 - fix bug: without palette tags, the 5 position bands got interpolated colors that changed with the number of items, because names had taken the palette colors first. the bands now use the first 5 palette colors; with tags, colors are assigned to names in order on every draw ( also when only the palette changes ). refresh the lock ( @plotdb/chart 3.19.0: names skip colors reserved by tags ). palette tags still decide the colors of the tagged items. snapshots updated


## v0.0.6

 - specify the `@makechart/base` version in `extend` ( `^0.2.2` ), instead of always loading the latest base ( main )


## v0.0.5

 - add `tabinfo`: descriptions ( en / zh-TW ) of the config sections, shown on the section tabs in the makechart style panel ( needs @plotdb/chart >= 3.17.0 )

## v0.0.4

 - add `desc` ( en / zh-TW ) to the config items, shown under the label in the makechart style panel

## v0.0.3

 - fix bug: tooltip was empty since glyphs didn't carry their data ( regression in 0.0.2 )
 - add hover test case


## v0.0.2

 - extend the lite base ( `@makechart/base` `lite/index.html`, no d3 ): needs `@makechart/base` >= 0.2.0
   and `@plotdb/chart` >= 3.7.0.
   transitions run on `chart.anim`, so animation can be recorded frame by frame ( `anim.manual` / `step` )
 - fix bug: `resize` threw when no palette is set
 - fix bug: removed glyphs shrank to 0 but were never removed from DOM
 - fix bug: removed glyphs shrank towards `cw/2` for y instead of `ch/2`
 - trace the glyph only when the glyph or threshold changes, instead of on every render
 - add test cases ( `test/index.ls`, run with `npm test` via `@makechart/viewer` )


## v0.0.1

init release
