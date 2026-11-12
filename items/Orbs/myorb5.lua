SMODS.Consumable {
    key = "myorb5",
    set = "Orb",
    loc_txt = {
        name = "myorb5",
        text = {
            "add a polychrome",
            "edition to one random",
            "card in your hand"
        }
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_polychrome
    end,
    atlas = "Orbs",
    pos = { x = 0, y = 1 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local editionless_jokers = SMODS.Edition:get_edition_cards(G.hand, true)
                local eligible_card = pseudorandom_element(editionless_jokers, 'myorb5')
                eligible_card:set_edition("e_polychrome", true)
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
    end,
    can_use = function(self, card)
        return next(SMODS.Edition:get_edition_cards(G.hand, true))
    end
}