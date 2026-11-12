SMODS.Consumable {
    key = "myhandsanitizer1",
    set = "Orb",
    loc_txt = {
        name = "myhandsanitizer1",
        text = {
            "add a random seal",
            "to a selected card"
        }
    },
    atlas = "Orbs",
    pos = { x = 0, y = 3 },
    config = {max_highlighted = 1},
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(SMODS.poll_seal({guaranteed = true, type_key="myhandsanitizer1"}), nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end
}