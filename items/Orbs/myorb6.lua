SMODS.Consumable {
    key = "myorb6",
    set = "Orb",
    loc_txt = {
        name = "myorb6",
        text = {
            "create a random",
            "joker with a foil",
            "holographic or",
            "polychrome edition"
        }
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_foil
        info_queue[#info_queue+1] = G.P_CENTERS.e_holo
        info_queue[#info_queue+1] = G.P_CENTERS.e_polychrome
        return {}
    end,
    atlas = "Orbs",
    pos = { x = 1, y = 1 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                local added_card = SMODS.add_card({ set = 'Joker', no_edition = true })
                local edition = poll_edition('myorb6', nil, true, true, { 'e_polychrome', 'e_holo', 'e_foil' })
                added_card:set_edition(edition, true)
                check_for_unlock({ type = 'have_edition' })
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.jokers and #G.jokers.cards < G.jokers.config.card_limit
    end
}