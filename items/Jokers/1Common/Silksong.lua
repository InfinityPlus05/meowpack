-- huge
SMODS.Joker {
    key = "skong",
    loc_txt = {
        name = "Silksong",
        text = {
            "silk it"
        }
    },
    config = { extra = {} },
    loc_vars = function (self, info_queue, card)
        return { vars = {} }
    end,
    rarity = 1,
    cost = -3,
    atlas = "MeowCollabNew",
    pos = { x = 1, y = 1 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        return {}
    end
}