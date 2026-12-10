# Change Logs

## v0.0.9

 - add style presets ( `mod.styles` ): default, airy ( 寬鬆 ), crowd ( 人群 ), vivid ( 鮮豔 ), dark ( 深色 )
 - sync `pkg.version` in the module with `package.json`


## v0.0.8

 - fix bug: loading `potrace-wasm` threw "assert is not a function" ( from the export detection of @plotdb/rescope in its hidden iframe ). declare the export ( `prop: ["loadFromCanvas"]` ) so the detection is skipped, and the emscripten globals are no longer exported to the chart context


## v0.0.7

 - fix bug: colors were assigned to the sorted legend first and never reset, so they depended on how many times the chart was drawn and on earlier data. colors are now assigned in the order categories first appear in the data. palette tags still decide the colors of the tagged items. snapshots updated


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
