SMODS.Booster {
    key = "mypack4",
    loc_txt = {
        name = "mypack4",
        text = {
            "Choose {C:attention}#1#{} of up to",
            "{C:attention}#2#{V:1} Orbs{} to",
            "be used immediately",
        },
        group_name = "mypack"
    },
    loc_vars = function (self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return {
            vars = {
                cfg.choose,
                cfg.extra,
                colours = {
                    HEX("5F806D")
                }
            }
        }
    end,
    config = { extra = 4, choose = 2 },
    atlas = "OrbPacks",
    pos = { x = 3, y = 0},
    cost = 8,
    weight = 0.075,
    draw_hand = true,
    kind = "Orb",
    create_card = function (self, card , i)
        return {
            set = "Orb",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = true,
            key_append = "myorb"
        }
    end,
    ease_background_colour = function (self)
        ease_colour(G.C.DYN_UI.MAIN, mix_colours(G.C.WHITE, G.C.BLACK, 0.9))
        ease_background_colour{new_colour = HEX("5F806D"), special_colour = darken(G.C.BLACK, 0.2), contrast = 2}
    end,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.1,
            initialize = true,
            lifespan = 3,
            speed = 0.2,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX("5F806D"), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
}