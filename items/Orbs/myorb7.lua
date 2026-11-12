SMODS.Consumable {
    key = "myorb7",
    set = "Orb",
    loc_txt = {
        name = "myorb7",
        text = {
            "create a {C:dark_edition}negative{} copy of",
            "a random consumable you have",
        }
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_negative
    end,
    atlas = "Orbs",
    pos = { x = 2, y = 1 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local cards = {}
        for _, v in ipairs(G.consumeables.cards) do
            if v.ability.name ~= "c_meow_myorb7" then
                table.insert(cards, v)
            end
        end
        G.E_MANAGER:add_event(Event({
            func = function()
                local card_to_copy, _ = pseudorandom_element(cards, 'myorb7')
                local copied_card = copy_card(card_to_copy)
                copied_card:set_edition("e_negative", true)
                copied_card:add_to_deck()
                G.consumeables:emplace(copied_card)
                return true
            end
        }))
    end,
    can_use = function(self, card)
        local other_card = false
        for _, c in ipairs(G.consumeables.cards) do
            if c.ability.name ~= "c_meow_myorb7" then
                other_card = true
                break
            end
        end
        return other_card
    end
}