SMODS.Joker {
    key = "research",
    loc_txt = {
        name = "Research",
        text = {
            "This Joker gains {C:red}+#2#{} Mult",
            "for each {C:attention}unscoring{} card",
            "in played hand",
            "{C:inactive}(Currently{} {C:red}+#1#{} {C:inactive}Mult){}"
        },
    },
    config = { extra = { gain = 0.5, mult = 0 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.gain } }
    end,
    rarity = 3,
    atlas = "MeowCollabNew",
    pos = { x = 2, y = 2 },
    blueprint_compat = true,
    cost = 8,
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.gain * (#context.full_hand - #context.scoring_hand)
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}