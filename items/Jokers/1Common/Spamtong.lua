SMODS.Joker {
    key = "tong",
    loc_txt = {
        name = "spamtong :3",
        text = {
            "WHAT!?",
            "WHY AM I [:3]",
            "IM NOT ONE OF THOSE [$!?!]ING [element = 6;]"
        }
    },
    config = { extra = { min = -0.2, max = 5.0} },
    rarity = 1,
    cost = 5,
    atlas = "MeowCollab",
    pos = { x = 11, y = 1},
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.joker_main then
            return {
                xmult = pseudorandom("Red.", card.ability.extra.min, card.ability.extra.max)
            }
        end
    end
}