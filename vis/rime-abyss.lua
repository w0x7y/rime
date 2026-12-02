-- Rime Abyss: The coldest take, on a darker background: no yellow or orange anywhere, with rose as the only warm accent.
-- https://github.com/w0x7y/rime

local lexers = vis.lexers

-- the colour names and derived shades
local c = {
	bg = '#15171c',
	bg_alt = '#1d2026',
	bg_sel = '#2c3039',
	comment = '#6b768c',
	muted = '#9aa4b6',
	fg = '#c2cde0',
	fg_bright = '#dde5f2',
	white = '#f2f6fc',
	red = '#e8879f',
	pink = '#d4aaff',
	yellow = '#9cf0dc',
	green = '#6fd0a8',
	cyan = '#4fb4dc',
	blue = '#6b9cf4',
	violet = '#937ff2',
	steel = '#7182a8',
	bg_dark = '#111317',
	border = '#252830',
	colorcolumn = '#191c21',
	whitespace = '#444b5a',
	parameter = '#f2bdca',
	macro = '#76d2dc',
	diff_add = '#233331',
	diff_change = '#1f2736',
	diff_text = '#2f3f5d',
	diff_delete = '#352830',
	search = '#3b5452',
	diag_error = '#2a2229',
	diag_warn = '#232d2f',
	diag_info = '#1e2432',
	diag_hint = '#1b272f',
	diag_ok = '#1e2a2a',
}

local function fg(name, attrs)
	return 'fore:' .. c[name] .. (attrs and ',' .. attrs or '')
end

-- A background that keeps the one under it: 'default' on later vis.
-- vis 0.9 keeps only its default colors, black when it redefines the palette
local keep_bg = 'default'
local vis09 = not vis.ui.style_push -- later vis keeps styles in vis.ui
if vis09 and vis.options.changecolors and os.execute('tput ccc >/dev/null 2>&1') then
	local tput = io.popen('tput colors 2>/dev/null')
	local colors = tput and tonumber(tput:read('l') or '')
	if tput then tput:close() end
	if colors and colors >= 256 then
		keep_bg = 'black'
	end
end

-- An unstyled sub-tag (heading.h1) takes its parent's style, as in Scintillua
if not getmetatable(lexers) then
	setmetatable(lexers, {__index = function(t, k)
		local parent = type(k) == 'string' and k:match('^(STYLE_.+)_[^_]+$')
		if parent then return t[parent] end
	end})
end

-- editor UI
-- back:default: no editor background of its own, so the terminal's shows through
lexers.STYLE_DEFAULT = 'fore:' .. c.fg .. ',back:default'
lexers.STYLE_NOTHING = 'back:default'
lexers.STYLE_CURSOR = 'fore:' .. c.bg .. ',back:' .. c.muted -- secondary cursors
lexers.STYLE_CURSOR_PRIMARY = 'fore:' .. c.bg .. ',back:' .. c.fg
lexers.STYLE_CURSOR_LINE = 'back:' .. c.bg_alt
-- keep_attribute: comments stay italic under these tints (later vis; 0.9 ignores it)
lexers.STYLE_COLOR_COLUMN = 'back:' .. c.colorcolumn .. ',keep_attribute'
lexers.STYLE_SELECTION = 'back:' .. c.bg_sel .. ',keep_attribute'
lexers.STYLE_LINENUMBER = fg('comment')
lexers.STYLE_LINENUMBER_CURSOR = fg('fg_bright', 'bold')
-- no fill of its own: vis-modal's pills sit on the editor's background
lexers.STYLE_STATUS = 'fore:' .. c.comment .. ',back:default'
lexers.STYLE_STATUS_FOCUSED = 'fore:' .. c.muted .. ',back:default'
lexers.STYLE_SEPARATOR = fg('border')
lexers.STYLE_INFO = fg('fg')
lexers.STYLE_EOF = fg('bg_sel')
lexers.STYLE_WHITESPACE = fg('whitespace')

-- tags with no syntax role
lexers.STYLE_ERROR = fg('red')
lexers.STYLE_UNDERLINE = 'underlined'
lexers.STYLE_HR = fg('comment')
lexers.STYLE_ERROR_INDENT = 'back:' .. c.diff_delete -- YAML
lexers.STYLE_FILENAME = fg('blue') -- compiler output
lexers.STYLE_MESSAGE = fg('fg')
lexers.STYLE_TAG_DAY = fg('yellow') -- Taskpaper

-- syntax (vis tag = syntax role)
lexers.STYLE_COMMENT = fg('comment', 'italics') -- comment
lexers.STYLE_STRING = fg('green') -- string
lexers.STYLE_STRING_ESCAPE = fg('cyan') -- string.escape
lexers.STYLE_STRING_SPECIAL = fg('cyan') -- string.special
lexers.STYLE_STRING_SYMBOL = fg('pink') -- string.special.symbol
lexers.STYLE_REGEX = fg('cyan') -- string.regexp
lexers.STYLE_NUMBER = fg('pink') -- number
lexers.STYLE_BOOLEAN = fg('pink') -- boolean
lexers.STYLE_CONSTANT = fg('pink') -- constant
lexers.STYLE_CONSTANT_BUILTIN = fg('cyan') -- constant.builtin
lexers.STYLE_IDENTIFIER = fg('fg') -- variable
lexers.STYLE_VARIABLE = fg('fg') -- variable
lexers.STYLE_VARIABLE_PARAMETER = fg('parameter') -- variable.parameter
lexers.STYLE_VARIABLE_BUILTIN = fg('cyan') -- variable.builtin
lexers.STYLE_PROPERTY = fg('red') -- property
lexers.STYLE_FUNCTION = fg('blue') -- function
lexers.STYLE_FUNCTION_BUILTIN = fg('cyan') -- function.builtin
lexers.STYLE_FUNCTION_MACRO = fg('macro') -- function.macro
lexers.STYLE_CONSTRUCTOR = fg('cyan') -- constructor
lexers.STYLE_ANNOTATION = fg('cyan') -- attribute
lexers.STYLE_CLASS = fg('yellow') -- type
lexers.STYLE_TYPE = fg('yellow') -- type
lexers.STYLE_TYPE_BUILTIN = fg('cyan') -- type.builtin
lexers.STYLE_MODULE = fg('yellow') -- module
lexers.STYLE_LIFETIME = fg('pink', 'italics') -- lifetime
lexers.STYLE_LABEL = fg('yellow') -- label
lexers.STYLE_KEYWORD = fg('violet') -- keyword
lexers.STYLE_KEYWORD_CONDITIONAL = fg('red', 'bold') -- keyword.conditional
lexers.STYLE_KEYWORD_REPEAT = fg('yellow') -- keyword.repeat
lexers.STYLE_KEYWORD_RETURN = fg('red') -- keyword.return
lexers.STYLE_KEYWORD_EXCEPTION = fg('red') -- keyword.exception
lexers.STYLE_KEYWORD_DIRECTIVE = fg('yellow') -- keyword.directive
lexers.STYLE_PREPROCESSOR = fg('yellow') -- keyword.directive
lexers.STYLE_OPERATOR = fg('muted') -- operator
lexers.STYLE_PUNCTUATION = fg('steel') -- punctuation
lexers.STYLE_PUNCTUATION_SPECIAL = fg('cyan') -- punctuation.special
lexers.STYLE_EMBEDDED = fg('cyan') -- punctuation.special
lexers.STYLE_TAG = fg('red') -- tag
lexers.STYLE_TAG_CHARS = fg('steel') -- punctuation
lexers.STYLE_TAG_UNKNOWN = fg('red', 'italics') -- tag
lexers.STYLE_ATTRIBUTE = fg('yellow') -- tag.attribute
lexers.STYLE_ATTRIBUTE_UNKNOWN = fg('yellow', 'italics') -- tag.attribute
lexers.STYLE_PSEUDOCLASS = fg('violet') -- selector.pseudo
lexers.STYLE_PSEUDOELEMENT = fg('violet') -- selector.pseudo
lexers.STYLE_HEADING = fg('blue', 'bold') -- markup.heading
lexers.STYLE_BOLD = 'bold' -- markup.strong
lexers.STYLE_ITALIC = 'italics' -- markup.italic
lexers.STYLE_CODE = fg('green') -- markup.raw
lexers.STYLE_LINK = fg('blue', 'underlined') -- markup.link.url
lexers.STYLE_REFERENCE = fg('cyan') -- markup.link.label
lexers.STYLE_LIST = fg('red') -- markup.list
lexers.STYLE_ADDITION = fg('green') -- diff.plus
lexers.STYLE_DELETION = fg('red') -- diff.minus
lexers.STYLE_CHANGE = fg('blue') -- diff.delta
lexers.STYLE_COMMAND = fg('violet') -- keyword
lexers.STYLE_COMMAND_SECTION = fg('blue', 'bold') -- markup.heading
lexers.STYLE_ENVIRONMENT = fg('yellow') -- type
lexers.STYLE_ENVIRONMENT_MATH = fg('pink') -- number
lexers.STYLE_LINE = fg('pink') -- number
lexers.STYLE_COLUMN = fg('pink') -- number

-- The plugins' colors. Themes load after the plugins; delete this part to keep theirs

-- vis-modal's pills: the mode's colored by mode (normal blue, insert green,
-- visual violet, replace red), the rest bg_sel, and all bg_sel without focus.
-- STYLES is edited in place: modal holds a reference
local modal = package.loaded['plugins/vis-modal']
if modal then
	local accents = {
		[vis.modes.NORMAL] = c.blue,
		[vis.modes.OPERATOR_PENDING] = c.blue,
		[vis.modes.INSERT] = c.green,
		[vis.modes.VISUAL] = c.violet,
		[vis.modes.VISUAL_LINE] = c.violet,
		[vis.modes.REPLACE] = c.red,
	}
	local pill = 'fore:' .. c.muted .. ',back:' .. c.bg_sel
	for m, styles in pairs(modal.STYLES) do
		styles.REGULAR = 'fore:' .. c.bg_dark .. ',back:' .. (accents[m] or c.blue) .. ',bold'
		styles.INVERTED = pill
	end
	modal.STYLES.UNFOCUSED.REGULAR = pill
end

-- vis-lspc: problems underlined in their color, over any background
local lspc = package.loaded['plugins/vis-lspc']
if lspc then
	for severity, color in pairs({error = 'red', warning = 'yellow', information = 'blue', hint = 'cyan'}) do
		lspc.diagnostic_styles[severity] = fg(color, 'underlined,back:' .. keep_bg)
	end
end

-- config/diagnostics: messages on tinted backgrounds, like Neovim's diagnostic virtual text
local diagnostics = package.loaded['config/diagnostics']
if diagnostics then
	local severities = {{'red', c.diag_error}, {'yellow', c.diag_warn}, {'blue', c.diag_info}, {'cyan', c.diag_hint}}
	for s, colors in ipairs(severities) do
		diagnostics.styles.message[s] = fg(colors[1]) .. ',back:' .. colors[2]
		diagnostics.styles.count[s] = fg(colors[1]) .. ',back:' .. c.bg_sel
	end
	diagnostics.styles.gap = 'back:' .. c.bg_sel
end

-- vis-gitsigns: added, changed and removed lines
local gitsigns = package.loaded['plugins/vis-gitsigns']
if gitsigns then
	gitsigns.colors.add = c.green
	gitsigns.colors.change = c.blue
	gitsigns.colors.removed = c.red
	gitsigns.base = c.bg -- bar and background tints fade into it
	gitsigns.shade = c.bg_alt -- the sign display's strip, one shade above the editor
	gitsigns.blame_style = fg('comment', 'italics')
end

-- vis-indent-guides: the whitespace color, as Neovim's indent guides
local guides = package.loaded['plugins/vis-indent-guides']
if guides then
	guides.style = fg('whitespace')
	guides.base = c.bg -- stock vis shades fade into it
end

-- vis-diredit: folders in blue
local diredit = package.loaded['plugins/vis-diredit']
if diredit then
	diredit.styles.dir = fg('blue')
end
