SMODS.Joker {
    key = "pluey",
    loc_txt = {
        name = "Forward Facing Pluey",
        text = {
            " This Joker gains {X:mult,C:white}X0.5{} Mult for each",
            "released chapter of {E:1,C:dark_edition}Deltarune{}",
	    "{C:inactive}(Currently {}{X:mult,C:white}X3.5{} {C:inactive}Mult){}"
        }
    },
    config = { extra = { mult = 3.5 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    rarity = 2,
    cost = 7,
    atlas = "MeowCollabNew",
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.mult,
                remove_default_message = true,
                message = "deltarune tomorrow",
                color = G.C.DARK_EDITION
            }
        end
    end
}






-- im really tired of making this mod....