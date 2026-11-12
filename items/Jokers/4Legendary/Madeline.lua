SMODS.Joker {
    key = "madeline",
    loc_txt = {
        name = "Madeline",
        text = {
            "If played hand contains a {C:attention}Two Pair{},",
            "each scored card permanently gains {X:red,C:white}X#1#{} Mult",
            "{s:0.8}({C:attention,s:0.8}Four of a Kind{s:0.8} counts as containing a {C:attention,s:0.8}Two Pair{s:0.8})"
        }
    },
    config = { extra = { gain = 0.5 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.gain } }
    end,
    rarity = 4,
    atlas = "MeowCollabNew",
    pos = { x = 0, y = 2 },
    soul_pos = { x = 1, y = 2 },
    blueprint_compat = true,
    cost = 20,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if (next(context.poker_hands["Two Pair"]) or next(context.poker_hands["Four of a Kind"])) then
                context.other_card.ability.perma_x_mult = context.other_card.ability.perma_x_mult + card.ability.extra.gain
                return {
                    extra = { message = localize('k_upgrade_ex'), colour = G.C.MULT }, card = card
               }
            end
        end
    end
}