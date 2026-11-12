SMODS.Back {
    key = "jaundice",
    loc_txt = {
        name = "Jaundice Deck",
        text = {
            "Earn an extra {C:money}$1{} of",
            "{C:attention}interest{} for every {C:money}$5{} you",
            "have at end of round, but earn",
            "no money from extra Hands"
        }
    },
    atlas = "ThreeThree",
    pos = { x = 0, y = 1 },
    unlocked = false,
    apply = function(self, back)
        G.GAME.modifiers.no_extra_hand_money = true
        G.GAME.interest_amount = G.GAME.interest_amount + 1
    end,
    check_for_unlock = function(self, args)
        return true
    end
}