SMODS.Joker {
    key = "braincell",
    loc_txt = {
        name = "Braincell",
        text = {
            "{C:red}+24{} Mult every third hand played", 
            "{C:purple}-7{} Mult to all other hands",
            "{C:inactive}#1#"
        }
    },
    config = { extra = { every = 2, loyalty_remaining = 2 } },
    loc_vars = function (self, info_queue, card)
        return { vars = {
            localize { type = 'variable', key = (card.ability.extra.loyalty_remaining == 0 and 'loyalty_active' or 'loyalty_inactive'), vars = { card.ability.extra.loyalty_remaining } }
        } }
    end,
    rarity = 1,
    cost = 5,
    atlas = "MeowCollabNew",
    pos = { x = 7, y = 0 },
    blueprint_compat = true,
    calculate = function(self, card, context)
        if context.joker_main then
            card.ability.extra.loyalty_remaining = (card.ability.extra.every - 1 - (G.GAME.hands_played - card.ability.hands_played_at_create)) %
                (card.ability.extra.every + 1)
            if not context.blueprint then
                if card.ability.extra.loyalty_remaining == 0 then
                    local eval = function(card) return card.ability.extra.loyalty_remaining == 0 and not G.RESET_JIGGLES end
                    juice_card_until(card, eval, true)
                end
            end
            if card.ability.extra.loyalty_remaining == card.ability.extra.every then
                return {
                    mult = 24
                }
            else
                local val = -7
                if to_big(mult + val) < to_big(0) then
                    val = -mult
                end
                return {
                    mult = val
                }
            end
        end
    end
}