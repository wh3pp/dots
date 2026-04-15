local wezterm = require("wezterm")
local config = wezterm.config_builder()
local theme = require("kanagawa")

config.adjust_window_size_when_changing_font_size = false
-- config.hide_tab_bar_if_only_one_tab = true
config.font = wezterm.font("CodeNewRoman Nerd Font")
config.font_size = 15.5
config.colors = theme.colors
config.colors.tab_bar = {
	background = theme.colors.background,
	active_tab = {
		bg_color = theme.colors.background,
		fg_color = theme.colors.cursor_fg,
	},
	inactive_tab = {
		bg_color = theme.colors.background,
		fg_color = theme.colors.ansi[7],
	},
}
config.window_background_opacity = 0.9

config.force_reverse_video_cursor = theme.force_reverse_video_cursor
config.use_fancy_tab_bar = false
config.show_new_tab_button_in_tab_bar = false

return config
