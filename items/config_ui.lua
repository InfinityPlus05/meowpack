SMODS.current_mod.config_tab = function()
	return {n = G.UIT.ROOT, config = {
		align = "cm",
        r = 0.1,
        colour = G.C.BLACK
	}, nodes = {
        {n=G.UIT.C, config={align = "cm", padding = 0.2}, nodes={
            {n=G.UIT.R, config={align = "cm"}, nodes={
                create_toggle({label = "OG Sprites", ref_table = MeowCollab.config, ref_value = "og_sprites",
                    callback = function(_set_toggle)
                        MeowCollab.config.og_sprites = _set_toggle
                        SMODS.save_mod_config(MeowCollab)
                    end
                })
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={
                {n=G.UIT.T, config={align = "cm", text = "(Requires restart)", colour = G.C.WHITE, scale = 1.2}}
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={

                {n=G.UIT.B, config={align = "cm", w = 1, h = 0.5}, nodes={}}
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={
                create_toggle({label = "Custom Stakes", ref_table = MeowCollab.config, ref_value = "stakes",
                    callback = function(_set_toggle)
                        MeowCollab.config.stakes = _set_toggle
                        SMODS.save_mod_config(MeowCollab)
                    end
                })
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={
                {n=G.UIT.T, config={align = "cm", text = "(They aren't that good be warned)", colour = G.C.WHITE, scale = 0.25}}
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={

                {n=G.UIT.B, config={align = "cm", w = 1, h = 0.1}, nodes={}}
            }},
            {n=G.UIT.R, config={align = "cm"}, nodes={
                create_toggle({label = "Lesbian Silly Cat", ref_table = MeowCollab.config, ref_value = "lesbian_silly_cat",
                    callback = function(_set_toggle)
                        MeowCollab.config.lesbian_silly_cat = _set_toggle
                        SMODS.save_mod_config(MeowCollab)
                    end
                })
            }},
        }}
	}}
end