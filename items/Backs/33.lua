SMODS.Back {
    key = "ThreeThree",
    loc_txt = {
        name = ":33",
        text = {
            "all the cards are 3",
            "",
            "yeah."
        }
    },
    atlas = "ThreeThree",
    pos = { x = 0, y = 0 },
    unlocked = false,
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                for k, v in pairs(G.playing_cards) do
                    assert(SMODS.change_base(v, nil, '3'))
                end
                return true
            end
        }))
    end,
    check_for_unlock = function(self, args)
        return true
    end
}