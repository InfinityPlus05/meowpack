SMODS.Consumable {
    key = "mycookie2",
    set = "Orb",
    loc_txt = {
        name = "mycookie2",
        text = {
            "select 3 cards,",
            "put the enhancment,",
            "edition and seal from",
            "the left card on",
            "the 2 right cards"
        }
    },
    config = { max_highlighted = 3, min_highlighted = 2 },
    atlas = "Orbs",
    pos = { x = 2, y = 2 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)

        local leftmost = G.hand.highlighted[1]
        for i = 1, #G.hand.highlighted do
            if G.hand.highlighted[i].T.x < leftmost.T.x then
                leftmost = G.hand.highlighted[i]
            end
        end

        for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    if G.hand.highlighted[i] ~= leftmost then
                        local conv_card = G.hand.highlighted[i]
                        if leftmost.edition then
                            conv_card:set_edition(leftmost.edition.key, true, true)
                        else
                            --conv_card:set_edition(nil, true, true)
                        end
                        if leftmost.seal then
                            conv_card:set_seal(leftmost.seal, true, true)
                        else
                            --conv_card:set_seal(nil, true, true)
                        end
                        if leftmost.ability.set == "Enhanced" then
                            conv_card:set_ability(leftmost.config.center.key)
                        else
                            --conv_card:set_ability(G.P_CENTERS.c_base)
                        end
                    end
                    return true
                end
            }))
        end

        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end
}