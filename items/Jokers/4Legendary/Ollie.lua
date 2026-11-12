SMODS.Joker {
    key = "ollie",
    loc_txt = {
        name = "Ollie",
        text = {
            "Retrigger all played",
	    "{C:attention,T:t_justice}Glass Cards{} twice",
            "{V:1,E:1,X:inactive,s:0.8}jaundice‎ ‎‎ ‎‎ ‎will‎ ‎‎ ‎‎ ‎be‎ ‎‎ ‎‎ ‎served...{}"
        }
    },
    config = { extra = { repetitions = 2 } },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return { vars = {colours = { HEX("FFFF00") }} }
    end,
    rarity = 4,
    cost = 10,
    atlas = "MeowCollab",
    pos = { x = 11, y = 0 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.cardarea == G.play and context.repetition and not context.repetition_only then
			if context.other_card.ability.name == "Glass Card" then
				return {
					message = 'Again!',
					repetitions = card.ability.extra.repetitions,
					card = card
				}
			end
		end
    end,
    in_pool = function(self, args)
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_glass') then
                return true
            end
        end
        return false
    end
}