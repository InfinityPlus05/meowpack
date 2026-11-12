SMODS.Blind {
    key = "cat",
    loc_txt = {
        name = "Cat",
        text = {
            "It's literally just a cat"
        }
    },
    atlas = "Blinds",
    pos = { x = 0, y = 0 },
    boss_colour = HEX("EE907E"),
    dollars = 1,
    mult = 0.001,
    boss = { min = 6 },
    set_blind = function (self)
        G.GAME.blind.chips = 1
        G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
    end,
    in_pool = function (self)
        return (not G.GAME.MeowCollabCatDefeated) and G.GAME.round_resets.ante >= 6
    end,
    defeat = function (self)
        G.GAME.MeowCollabCatDefeated = true
    end
}