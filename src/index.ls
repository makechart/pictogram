utils = {}
utils.preproc = ({canvas, light}) ->
  ctx = canvas.getContext '2d'
  imageData = ctx.getImageData(0, 0, canvas.width, canvas.height)
  pixels = imageData.data
  histogram = []
  for i in [0 to pixels.length - 4] by 4
    brightness = 0.299 * pixels[i] + 0.587 * pixels[i + 1] + 0.114 * pixels[i + 2]
    if pixels[i + 3] => histogram.push brightness
  histogram.sort (a,b) -> if a < b => -1 else if a > b => 1 else 0
  light = histogram[Math.floor(light * histogram.length) <? (histogram.length - 1)]
  for i in [0 to pixels.length - 4] by 4
    brightness = 0.299 * pixels[i] + 0.587 * pixels[i + 1] + 0.114 * pixels[i + 2]
    if brightness <= light
      pixels[i] = 0
      pixels[i+1] = 0
      pixels[i+2] = 0
    else
      pixels[i] = 255
      pixels[i+1] = 255
      pixels[i+2] = 255
  ctx.putImageData imageData, 0, 0

sample-icon ="""data:image/svg+xml;base64,PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0idXRmLTgiPz48c3ZnIHZpZXdCb3g9IjAgMCAxMDAgMTAwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDBweCIgaGVpZ2h0PSIyMDBweCIgeG1sbnM6eGxpbms9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkveGxpbmsiIHN0eWxlPSJ3aWR0aDoxMDAlO2hlaWdodDoxMDAlO2JhY2tncm91bmQtc2l6ZTppbml0aWFsO2JhY2tncm91bmQtcmVwZWF0LXk6aW5pdGlhbDtiYWNrZ3JvdW5kLXJlcGVhdC14OmluaXRpYWw7YmFja2dyb3VuZC1wb3NpdGlvbi15OmluaXRpYWw7YmFja2dyb3VuZC1wb3NpdGlvbi14OmluaXRpYWw7YmFja2dyb3VuZC1vcmlnaW46aW5pdGlhbDtiYWNrZ3JvdW5kLWNvbG9yOmluaXRpYWw7YmFja2dyb3VuZC1jbGlwOmluaXRpYWw7YmFja2dyb3VuZC1hdHRhY2htZW50OmluaXRpYWw7YW5pbWF0aW9uLXBsYXktc3RhdGU6cGF1c2VkIiA+PGcgY2xhc3M9ImxkbC1zY2FsZSIgc3R5bGU9InRyYW5zZm9ybS1vcmlnaW46NTAlIDUwJTt0cmFuc2Zvcm06cm90YXRlKDBkZWcpIHNjYWxlKDEsIDEpO2FuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjxjaXJjbGUgZmlsbD0iIzg0OWI4NyIgcj0iMTAuODc2IiBjeT0iMTUuODc2IiBjeD0iNTAiIHN0eWxlPSJmaWxsOnJnYigyOSwgMTQsIDExKTthbmltYXRpb24tcGxheS1zdGF0ZTpwYXVzZWQiID48L2NpcmNsZT4KPGcgc3R5bGU9ImFuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjxwYXRoIGZpbGw9IiM4NDliODciIGQ9Ik02OC43NjQgNTguNjM1YTMuOTg1IDMuOTg1IDAgMCAxLTMuOTg1LTMuOTg1di02LjY0MmMwLTguMTQ5LTYuNjMtMTQuNzc5LTE0Ljc3OS0xNC43NzlzLTE0Ljc3OSA2LjYzLTE0Ljc3OSAxNC43Nzl2Ni42NDJhMy45ODUgMy45ODUgMCAxIDEtNy45NyAwdi02LjY0MmMwLTEyLjU0NCAxMC4yMDUtMjIuNzQ5IDIyLjc0OS0yMi43NDlzMjIuNzQ5IDEwLjIwNSAyMi43NDkgMjIuNzQ5djYuNjQyYzAgMi4yLTEuNzg0IDMuOTg1LTMuOTg1IDMuOTg1eiIgc3R5bGU9ImZpbGw6cmdiKDI5LCAxNCwgMTEpO2FuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjwvcGF0aD48L2c+CjxwYXRoIGQ9Ik0zOC40MTcgMzIuMTY3aDIzLjE2N3YzMy42NjdIMzguNDE3eiIgZmlsbD0iIzg0OWI4NyIgc3R5bGU9ImZpbGw6cmdiKDI5LCAxNCwgMTEpO2FuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjwvcGF0aD4KPHBhdGggZmlsbD0iIzg0OWI4NyIgZD0iTTQzLjM5OSA1My40ODdhNC45NCA0Ljk0IDAgMCAwLTQuOTQgNC45NFY5MC4wNmE0Ljk0IDQuOTQgMCAwIDAgOS44OCAwVjU4LjQyN2E0Ljk0IDQuOTQgMCAwIDAtNC45NC00Ljk0eiIgc3R5bGU9ImZpbGw6cmdiKDI5LCAxNCwgMTEpO2FuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjwvcGF0aD4KPHBhdGggZmlsbD0iIzg0OWI4NyIgZD0iTTU2LjYwMSA1My40ODdhNC45NCA0Ljk0IDAgMCAxIDQuOTQgNC45NFY5MC4wNmE0Ljk0IDQuOTQgMCAwIDEtOS44OCAwVjU4LjQyN2E0Ljk0IDQuOTQgMCAwIDEgNC45NC00Ljk0eiIgc3R5bGU9ImZpbGw6cmdiKDI5LCAxNCwgMTEpO2FuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPjwvcGF0aD4KPG1ldGFkYXRhIHhtbG5zOmQ9Imh0dHBzOi8vbG9hZGluZy5pby9zdG9jay8iIHN0eWxlPSJhbmltYXRpb24tcGxheS1zdGF0ZTpwYXVzZWQiID48ZDpuYW1lIHN0eWxlPSJhbmltYXRpb24tcGxheS1zdGF0ZTpwYXVzZWQiID5tYW48L2Q6bmFtZT4KCgo8ZDp0YWdzIHN0eWxlPSJhbmltYXRpb24tcGxheS1zdGF0ZTpwYXVzZWQiID5tYW4scGVvcGxlLGNoYXJhY3RlcixwZXJzb24sZmlndXJlLGlkb2wsZG9sbDwvZDp0YWdzPgoKCjxkOmxpY2Vuc2Ugc3R5bGU9ImFuaW1hdGlvbi1wbGF5LXN0YXRlOnBhdXNlZCIgPmJ5PC9kOmxpY2Vuc2U+CgoKPGQ6c2x1ZyBzdHlsZT0iYW5pbWF0aW9uLXBsYXktc3RhdGU6cGF1c2VkIiA+bXE1dXg8L2Q6c2x1Zz48L21ldGFkYXRhPjwvZz48IS0tIGdlbmVyYXRlZCBieSBodHRwczovL2xvYWRpbmcuaW8vIC0tPjwvc3ZnPg=="""
module.exports =
  pkg:
    name: 'pictogram', version: '0.0.9'
    # lite: 不帶 d3 的 base. 補間改用 chart.anim, 可以逐格錄影 ( 見 @plotdb/chart utils/anim )
    extend: {name: "@makechart/base", version: "^0.2.2", path: "lite/index.html"}
    dependencies: [
      {name: "ldfile", version: \main, path: "index.min.js"}
      # prop: 只取 loadFromCanvas. 沒寫的話 rescope 會在隱藏 iframe 裡用 eval 偵測匯出, 測完把 emscripten 的全域變數清掉,
      # wasm 非同步初始化回來時找不到 assert, 丟 "assert is not a function" ( 實際用的那份不受影響 ). global: true 對 js 沒作用
      {name: "potrace-wasm", version: \main, path: "index.js", prop: <[loadFromCanvas]>}
    ]
    i18n: {}
  init: ({root, ctx, t, pubsub}) ->
    pubsub.fire \init, mod: mod({ctx, t})

mod = ({ctx, t}) ->
  {chart,ldfile,loadFromCanvas} = ctx
  {anim: {join}} = chart.utils
  svgns = "http://www.w3.org/2000/svg"
  utils.trace-svg = (opt) -> new Promise (res, rej) ->
    size = opt.size or 256
    light = opt.light or 0.5
    file = opt.file
    img = new Image!
    img.onload = ->
      canvas = document.createElement 'canvas'
      ctx = canvas.getContext \2d
      scale = Math.min(size / img.width, size / img.height)
      canvas.width = size
      canvas.height = size
      [iw, ih] = [img.width * scale, img.height * scale]
      ctx.drawImage img, (size - iw)/2, (size - ih)/2, iw, ih
      utils.preproc {canvas, light}
      loadFromCanvas canvas, {}
        .then (svg) -> res svg
        .catch (e) -> rej e
    if typeof(file) == \string => img.src = file
    else
      fr = new FileReader!
      fr.onload = -> img.src = fr.result
      fr.readAsDataURL file

  sample: ->
    raw: [1 to 100].map (val) ~>
      name: "N-#val"
      cat: "Type #{Math.ceil(Math.random! * 4)}"
      value: Math.ceil(Math.random! * 3)
    binding:
      cat: key: \cat
      name: key: \name
  # 樣式預設集: 網站先把設定重設成預設值, 再深度合併 config. 所以只寫跟預設不同的部分
  styles:
    * id: \default, name: {en: "Default", "zh-TW": "預設"}, config: {}
    # 圖示之間留白, 一個一個數得清楚
    * id: \airy, name: {en: "Airy", "zh-TW": "寬鬆"}
      config: padding: 0.3
    # 圖示放大到彼此重疊, 像一群人擠在一起
    * id: \crowd, name: {en: "Crowd", "zh-TW": "人群"}
      config: padding: -0.25
    # 鮮豔的配色, 圖例在下
    * id: \vivid, name: {en: "Vivid", "zh-TW": "鮮豔"}
      config:
        palette: {colors: <[#ff595e #ffca3a #8ac926 #1982c4 #6a4c93]>}
        legend: {position: \bottom, actions: false}
    # 深色底, 亮色圖示
    * id: \dark, name: {en: "Dark", "zh-TW": "深色"}
      config:
        background: \#1d2125
        color: \#e8eaed
        palette: {colors: <[#48cae4 #ffd166 #ff5d8f #9be564 #c77dff]>}
  config: chart.utils.config.from({
    preset: \default
    legend: \legend
    tip: \tip
  }) <<<
    shape:
      glyph: type: \upload, desc: {en: "image used as the icon, traced into a one-color shape; a person icon is used when empty", "zh-TW": "當作圖示的圖片，會描成單色的形狀；未上傳時使用人形圖示"}
      threshold: type: \number, default: 0.5, min: 0, max: 1, step: 0.01, desc: {en: "share of the uploaded image's pixels, darkest first, that become the shape when tracing ( 0 to 1 ); higher makes the icon fuller", "zh-TW": "描圖時由最暗算起，多少比例的像素會成為形狀 ( 0 到 1 )；越大圖示越飽滿"}
    padding: type: \number, default: 0, min: -1, max: 1, step: 0.01, desc: {en: "space around each icon as a share of its cell ( -1 to 1 ); negative values enlarge the icons so they overlap", "zh-TW": "每個圖示周圍的留白，佔格子大小的比例 ( -1 到 1 )；負值會放大圖示使其互相重疊"}
  # 段落 ( tab ) 的說明, key 是段落的路徑. preset 的段落由 chart.utils.config.tabinfo 掛上來, 共用的 common 由核心補
  tabinfo: chart.utils.config.tabinfo({legend: \legend, tip: \tip}) <<<
    shape: desc: {en: "the icon repeated to show the values; upload an image to use your own", "zh-TW": "重複排列來表示數值的圖示；可以上傳圖片換成自己的"}
  dimension:
    value: type: \R
    cat: type: \C
    name: type: \N
  init: ->
    @tint = tint = new chart.utils.tint!
    @g = Object.fromEntries <[view legend]>.map ~> [it, @layout.get-group it]
    @g.defs = @svg.appendChild document.createElementNS(svgns, \g)
    @g.defs.setAttribute \class, \defs
    @defs = @g.defs.appendChild document.createElementNS(svgns, \defs)
    @tip = new chart.utils.tip {
      root: @root
      accessor: ({evt}) ~>
        if !(evt.target and d = evt.target.__data__) => return null
        return {name: (if d.cat => "#{d.cat} / " else '') + (d.name or ''), value: ''}
      range: ~> @layout.get-node \view .getBoundingClientRect!
    }
    @legend = new chart.utils.legend do
      layout: @layout
      name: \legend
      root: @root
      shape: (d) -> @setAttribute \fill, tint.get d.key
    @legend.on \select, ~> @parse!; @bind!; @resize!; @render!
  destroy: -> if @tip => @tip.destroy!
  parse: ->
    hash = {}
    if @binding.cat =>
      @data.map (d) -> hash[d.cat] = true
      @cats = [k for k,v of hash]
      if @binding.value? =>
        list = @data
          .map (d) -> for i from 0 til d.value => d{cat, name}
          .reduce(((a,b) -> a ++ b),[])
      else
        list = @data
    else
      hash[''] = true
      @cats = []
      if @binding.value? =>
        list = @data
          .map (d) -> for i from 0 til d.value => {cat: '', name: d.name}
          .reduce(((a,b) -> a ++ b),[])
      else
        list = @data.map (d) -> {cat: '', name: d.name}

    list.map (d,i) -> d._idx = i
    # 配色依類別在資料裡出現的順序 ( 圖例是排過序的, 先拿色的話顏色會跟著畫了幾次而變 ),
    # 也讓換資料後舊類別不再佔著色號. reset → set ( 整個色盤, tag 指定的類別才會先佔好它的顏色 ) → 依資料順序分配
    @tint.reset!
    if @cfg.palette => @tint.set @cfg.palette
    if @binding.cat => Array.from(new Set(@data.map -> it.cat)).map ~> @tint.get it
    @cats.sort!
    @legend.data @cats.map(-> {key: it, text: it})

    @parsed = list.filter ~>
      !@cats.length or !@cfg.legend.enabled or @legend.is-selected(it.cat)
    @parsed.map -> it._removing = false
    @parsed.sort (a,b) ->
      if hash[a.cat] < hash[b.cat] => return 1 else if hash[a.cat] > hash[b.cat] => return -1
      return if a.cat < b.cat => -1 else if a.cat > b.cat => 1 else 0
    @parsed.map (d,i) -> d._order = i
    @sum = @parsed.length

  resize: ->
    @tip.toggle(if @cfg.{}tip.enabled? => @cfg.tip.enabled else true)
    @legend.config @cfg.legend
    @root.querySelector('.pdl-layout').classList.toggle \legend-bottom, (@cfg.legend.position == \bottom)
    @legend.update!
    @layout.update false
    @tint.set @cfg.palette

  render: ->
    {tint,cfg} = @
    q = Math.round(Math.sqrt(@sum))
    [r,c] = [q or 1, Math.ceil(@sum / q) or 1]
    box = @layout.get-box \view
    [cw ,ch] = [box.width / c, box.height / r]
    tween = (n, attrs, opt = {}) ~> @anim.tween n, attrs, {duration: 350} <<< opt
    use-of = (n) -> n.querySelector \use.data
    gj = join root: @g.view, tag: \g, cls: \data, data: @parsed, key: (-> it._idx)
    # 移除的先把圖示縮掉再拿掉 ( d3 版的移除會被接著的補間取消, 縮掉的 g 一直留著 )
    gj.exit.map (n) ->
      d = n.__data__
      d._removing = true
      tween use-of(n), {x: cw/2, y: ch/2, opacity: 0, transform: "scale(0,0)"}, do
        duration: 150
        end: -> if n.__data__._removing => n.remove!
    gj.enter.map (n) ->
      d = n.__data__
      idx = d._order
      [x, y] = [cw * (idx % c), ch * (Math.floor(idx / c))]
      n.setAttribute \transform, "translate(#x, #y)"
      n.appendChild document.createElementNS(svgns, \use)
        ..setAttribute \class, \data
        ..setAttribute \opacity, 0
        ..setAttribute \x, cw/2
        ..setAttribute \y, ch/2
        ..setAttribute \transform, "scale(0,0)"

    # 同 d3 版: 移除中的 g 也一起移動 ( 只是圖示已經縮掉 )
    Array.from(@g.view.querySelectorAll ':scope > g.data').map (n) ->
      d = n.__data__
      pad = cfg.padding or 0
      idx = d._order
      [x, y] = [cw * (idx % c), ch * (Math.floor(idx / c))]
      [x, y] = [x + (cw * pad / 2), y + (ch * pad / 2)]
      tween n, {transform: "translate(#x, #y)"}
      # d3 的 append 會把資料傳給子節點, tip 靠 evt.target ( 這個 use ) 的資料; 這裡自己掛上
      use-of(n).__data__ = d
      if d._removing => return
      scale = Math.min((cw * (1 - pad)) / 256, (ch * (1 - pad)) / 256)
      tween use-of(n), do
        fill: tint.get d.cat
        opacity: 1
        x: 0
        y: 0
        transform: "scale(#scale,#scale)"
        href: '#glyph'

    q = if @p => @p else Promise.resolve!
    @p = q
      .then ~>
        file = ((@cfg.shape.glyph or []).0 or {})
        url = file.dataurl or sample-icon
        # 圖示與門檻沒變就不必重描 ( 描圖要跑 potrace, 不便宜 )
        if (key = "#{@cfg.shape.threshold}:#url") == @_glyph-key => return
        @_glyph-key = key
        utils.trace-svg {file: url, light: @cfg.shape.threshold}
      .then (svg) ~>
        if !svg => return
        div = document.createElement(\div)
        div.innerHTML = svg
        g = div.querySelector('g').cloneNode(true)
        g.setAttribute \id, \glyph
        g.removeAttribute \fill
        @svg.querySelector('g.defs defs').innerHTML = ""
        @svg.querySelector('g.defs defs').appendChild g
    @legend.render!
