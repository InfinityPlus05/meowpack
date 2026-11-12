SMODS.Consumable {
    key = "mylake1",
    set = "Orb",
    loc_txt = {
        name = "mylake1",
        text = {
            "{C:money}#1# dolar{} per club",
            "held in hand"
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                (G.GAME.MeowCollab_OrbMultiplier or 1)
            }
        }
    end,
    atlas = "Orbs",
    pos = { x = 3, y = 2 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local used_tarot = copier or card
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                used_tarot:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.cards do
            if G.hand.cards[i]:is_suit('Clubs', true, false) then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        -- G.hand.cards[i]:flip()
                        -- play_sound('card1', percent)
                        ease_dollars((G.GAME.MeowCollab_OrbMultiplier or 1), true)
                        G.hand.cards[i]:juice_up(0.3, 0.3)
                        return true
                    end
                }))
            end
        end
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 0
    end
}