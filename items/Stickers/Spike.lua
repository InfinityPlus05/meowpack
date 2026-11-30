SMODS.Sticker {
    key = "spike",
    loc_txt = {
        name = "Spiked",
        label = "Spiked",
        text = {
            "{X:dark_edition,C:white}X0.75{} Mult"
        }
    },
    loc_vars = function (self, info_queue, card)
        return {vars = {
            colours = {
                HEX("735CF7")
            }
        }}
    end,
    badge_colour = HEX("7ab7cc"),
    atlas = "MeowCollabStickers",
    pos = { x = 1, y = 0 },
    needs_enable_flag = true,
    -- apply = function (self, card, val)
    --     card.ability[self.key] = val
    -- end
    should_apply = function(self, card, center, area, bypass_roll)
		if area == G.shop_jokers then
			return SMODS.Sticker.should_apply(self, card, center, area, bypass_roll)
		end
		return false
	end,
    calculate = function (self, card, context)
        if context.joker_main and not context.blueprint then
            return {
                remove_default_message = true,
                xmult = 0.75,
                message = "0.75X",
                colour = HEX("735CF7")
            }
        end
    end
}