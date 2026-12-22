-- Looks configuration
hl.config({
	input = {kb_layout = "fr"},

	general =  {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 2,
		layout = dwindle,
		resize_on_border = true,
		},
	
	decoration = {
		rounding = 13,
		active_opacity = 1,
		inactive_opacity = 0.75,
		fullscreen_opacity = 1,
		dim_inactive = true,
		dim_strength = 0.5,

		blur = {
			enabled = true,
			size = 1,
			passes = 2,
			brightness = 0.8,
			}
		},
	})
