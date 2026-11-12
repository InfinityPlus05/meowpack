SMODS.Joker {
    key = "gsl",
    loc_txt = {
        name = "Green Star Lake",
        text = {
            "{X:meow_emult,C:white}^#1#{} Mult",
            "{C:red,E:1}Sets the background music to {C:green,E:1}Green Star Lake{}",
            "{C:inactive,s:0.8}Is it {C:dark_edition,E:1,s:0.8}really {C:inactive,s:0.8}worth it?{}"
        }
    },
    config = { extra = { mult = 1.1 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    rarity = 3,
    atlas = "MeowCollab",
    pos = { x = 1, y = 0 },
    blueprint_compat = true,
    cost = 8,
    calculate = function (self, card, context)
        if context.joker_main then
            return {
                remove_default_message = true,
                mult = math.floor((mult ^ 1.1) - mult),
                message = "^1.1",
                colour = G.C.UI.TEXT_DARK,
                sound = "meow_emult"
            }
        end
    end
}