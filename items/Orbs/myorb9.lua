SMODS.Consumable {
    key = "myorb9",
    set = "Orb",
    loc_txt = {
        name = "myorb9",
        text = {
            "#1#"
        }
    },
    loc_vars = function (self, info_queue, card)
        local desc = "estrogen"
        if math.random() < 1/10 then
            desc = "vee take the estrogen"
        end
        return {
            vars = {
                desc
            }
        }
    end,
    atlas = "Orbs",
    pos = { x = 0, y = 2 },
    display_size = { w = 71, h = 71 },
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 0
    end,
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
            local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('card1', percent)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            G.E_MANAGER:add_event(Event({
                func = function()
                    local _card = G.hand.cards[i]
                    if _card:get_id() == 13 or _card:get_id() == 11 then
                        assert(SMODS.change_base(_card, nil, "Queen"))
                    end
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.cards[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.5)
    end
}