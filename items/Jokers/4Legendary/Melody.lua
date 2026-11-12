SMODS.Joker {
    key = "Melody",
    loc_txt = {
        name = "Melody",
        text = {
            "{C:red,E:2}All face cards are debuffed{}",
            "{C:red,E:2}After Play or Discard, always draw 3 cards{}",
            "Each {C:attention}Ace{} held in hand gives {C:white,X:mult}X2{} Mult",
	    "{s:0.8,C:green}\"You never stood a chance.\""
        }
    },
    config = { extra = { xmult = 2 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,
    rarity = 4,
    atlas = "MeowCollabNew",
    pos = { x = 6, y = 1 },
    soul_pos = { x = 7, y = 1 },
    blueprint_compat = true,
    cost = 20,
     calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card:get_id() == 14 then
            if context.other_card.debuff then
                return {
                    message = localize('k_debuffed'),
                    colour = G.C.RED
                }
            else
                return {
                    x_mult = card.ability.extra.xmult
                }
            end
        end
        if #SMODS.find_card("j_chicot", false) == 0 then
            if context.drawing_cards and (G.GAME.current_round.hands_played ~= 0 or G.GAME.current_round.discards_used ~= 0) then
                return {
                    cards_to_draw = 3
                }
            end
            if context.debuff_card and context.debuff_card:is_face(true) then
                return { debuff = true }
            end
        end
    end
}