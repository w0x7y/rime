---
title: vis
description: a rime theme for the vis editor, with vis-ts-highlight and plugin colors.
---

# vis

a theme per variant for [vis](https://github.com/martanne/vis). it colors the editor, the lexers' syntax tags and the finer tags vis-ts-highlight and vis-semantic-tokens look up, so conditionals, parameters and macros get their own colors. when they're loaded it also colors vis-modal's mode pills, vis-lspc's diagnostics, vis-gitsigns, vis-indent-guides and vis-diredit. it works on vis 0.9 and later, and was tested on a build from after 0.9.

{{downloads}}

## install

```sh
mkdir -p ~/.config/vis/themes
curl -fsSL https://raw.githubusercontent.com/w0x7y/rime/main/vis/{{slug}}.lua -o ~/.config/vis/themes/{{slug}}.lua
```

then run `:set theme` with the file's name, or set it in `visrc.lua`:

```lua
vis.events.subscribe(vis.events.INIT, function()
	vis:command("set theme {{slug}}")
end)
```

## notes

- the editor leaves its background unset, so your terminal's shows through. pair it with a [terminal port](/ports) for the matching color.
- vis's own lexers put every keyword in one tag, so `if`, `for` and `return` share the violet keyword color. with vis-ts-highlight they get their own colors, as in neovim.
- the plugin colors sit at the end of the file. delete that part to keep a plugin's own colors.
