SMODS.Consumable {
    key = "myorb2",
    set = "Orb",
    loc_txt = {
        name = "myorb2",
        text = {
            "destroy the 5",
            "rightmost cards",
            "in your hand"
        }
    },
    atlas = "Orbs",
    pos = { x = 1, y = 0 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local destroyed_cards = {}
        for i = 1, 5 do
            destroyed_cards[#destroyed_cards+1] = G.hand.cards[#G.hand.cards-i+1]
        end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        SMODS.destroy_cards(destroyed_cards)

        delay(0.6)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 0
    end
}