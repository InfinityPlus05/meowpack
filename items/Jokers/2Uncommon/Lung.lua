SMODS.Joker {
    key = "lungcancer",
    loc_txt = {
        name = "Lung Cancer",
        text = {
            "{X:mult,C:white}X4{} Mult,",
            "{}loses {}{X:mult,C:white}X0.25{} Mult",
	    "per {C:attention}hand{} played",
            "{C:red,E:1}Can go below {}{X:mult,C:white}X1{C:red,E:1} Mult",
            "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)"
        }
    },
    config = { extra = { mult = 4 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    rarity = 2,
    atlas = "MeowCollab",
    pos = { x = 5, y = 0 },
    blueprint_compat = true,
    cost = 6,
    add_to_deck = function (self, card, from_debuff)
        if not from_debuff then
            card.ability.extra_value = -53
            card:set_cost()
        end
    end,
    calculate = function (self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.mult
            }
        end

        if context.after and not context.blueprint then
            card.ability.extra.mult = card.ability.extra.mult - 0.25
            return {
                message = "Downgrade",
                colour = G.C.MULT
                }
        end
    end
}