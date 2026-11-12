SMODS.Consumable {
    key = "myorb4",
    set = "Orb",
    loc_txt = {
        name = "myorb4",
        text = {
            "add between 1 and",
            "247 chips to a card"
        }
    },
    atlas = "Orbs",
    pos = { x = 3, y = 0 },
    config = {max_highlighted = 1},
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local up_card = G.hand.highlighted[1]
        local chips = pseudorandom("myorb4", 1, 247)
        up_card.ability.perma_bonus = (up_card.ability.perma_bonus or 0) + chips
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.4,
            func = function ()
                attention_text({
                    text = "+"..chips,
                    scale = 1.3,
                    hold = 1.4,
                    major = card,
                    backdrop_colour = G.C.CHIPS,
                    align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and
                        'tm' or 'cm',
                    offset = { x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and -0.2 or 0 },
                    silent = true
                })
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.06 * G.SETTINGS.GAMESPEED,
                    blockable = false,
                    blocking = false,
                    func = function()
                        play_sound('tarot2', 0.76, 0.4)
                        return true
                    end
                }))
                play_sound('tarot2', 1, 0.4)
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
    end
}