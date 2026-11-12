SMODS.Joker {
    key = "nova",
    loc_txt = {
        name = "nova",
        text = {
            "Gains {X:meow_emult,C:white}^#1#{} Mult every time a",
            "{C:rare}Rare{} or {C:legendary}Legendary{} Joker is sold",
            "{C:inactive}(Currently {X:meow_emult,C:white}^#2#{C:inactive} Mult)",
	    "{X:meow_emult,C:legendary,s:0.7,E:2}that's‎ ‎‎it.‎ ‎‎you're‎ ‎‎going‎ ‎‎in‎ ‎‎the‎ ‎‎timeloop.",
        }
    },
    config = { extra = { gain = 0.25, mult = 1 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.gain, card.ability.extra.mult } }
    end,
    rarity = 4,
    atlas = "MeowCollab",
    pos = { x = 0, y = 1 },
    soul_pos = { x = 1, y = 1 },
    blueprint_compat = true,
    cost = 20,
    calculate = function (self, card, context)
        if context.joker_main then
            
            return {
                remove_default_message = true,
                mult = math.floor((mult ^ card.ability.extra.mult) - mult),
                message = "^" .. card.ability.extra.mult,
                colour = G.C.UI.TEXT_DARK,
                sound = "meow_emult"
            }
        end

        if context.selling_card and not context.blueprint then
            if type(context.card.config.center.rarity) == "number" then
                if context.card.config.center.rarity >= 3 then
                    card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.gain
                    return {
                        message = 'Upgraded!',
                        colour = G.C.CHIPS,
                        card = card
                    }
                end
            end
        end
    end
}