SMODS.Joker {
    key = "icepellet",
    loc_txt = {
        name = "Ice Pellet",
        text = {
            "First played card",
            "with {C:diamonds}Diamond{} suit gives",
            "{X:chips,C:white}X#1#{} Chips when scored",
        }
    },
    config = { extra = { xchips = 2.5 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.xchips } }
    end,
    rarity = 1,
    cost = 5,
    atlas = "MeowCollabNew",
    pos = { x = 0, y = 1 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Diamonds") then
            local is_first_face = false
            for i = 1, #context.scoring_hand do
                if context.scoring_hand[i]:is_suit("Diamonds") then
                    is_first_face = context.scoring_hand[i] == context.other_card
                    break
                end
            end
            if is_first_face then
                return {
                    xchips = card.ability.extra.xchips
                }
            end
        end
    end
}