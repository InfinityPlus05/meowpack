-- lmao this doesnt work
-- fuck lua

-- chat i have an idea

-- lol. lmao even. -nova

SMODS.Sticker {
    key = "yuri",
    config = { card_limit = -1 },
    loc_txt = {
        name = "Yuri",
        label = "Yuri",
        text = {
            "#1#"
        }
    },
    loc_vars = function (self)
        local desc = "-1 Joker slot"
        if math.random() < 2/47 then desc = "KILL VEE KILL VEE KILL VEE KILL VEE KILL VEE KILL VEE KILL VEE KILL VEE" end
        return {
            vars = {
                desc
            }
        }
    end,
    should_apply = function(self, card, center, area, bypass_roll)
		if area == G.shop_jokers then
			return SMODS.Sticker.should_apply(self, card, center, area, bypass_roll)
		end
		return false
	end,
    badge_colour = HEX("a30262"),
    atlas = "MeowCollabStickers",
    pos = { x = 1, y = 1 },
    needs_enable_flag = true, -- SET TRUE WHEN DONE WITH TESTING
    rate = 0.175
}

--local add_to_deck_orig = Card.add_to_deck
--Card.add_to_deck = function (self, from_debuff)
    --if self.ability.meow_yuri == true and G.jokers and not from_debuff and (self.area == nil or self.area == G.jokers) then
        --G.jokers.config.card_limit = G.jokers.config.card_limit - 1
    --end

    --add_to_deck_orig(self, from_debuff)
--end

--local remove_from_deck_orig = Card.remove_from_deck
--Card.remove_from_deck = function (self, from_debuff)
    --if self.ability.meow_yuri == true and G.jokers and not from_debuff and (self.area == nil or self.area == G.jokers) then
        --G.jokers.config.card_limit = G.jokers.config.card_limit + 1
    --end

    --remove_from_deck_orig(self, from_debuff)
--end