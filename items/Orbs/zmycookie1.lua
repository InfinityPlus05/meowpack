SMODS.Consumable {
    key = "mycookie1",
    set = "Orb",
    loc_txt = {
        name = "mycookie1",
        text = {
            "add a veemowo",
            "to your jokers"
        }
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.j_meow_vee
    end,
    atlas = "Orbs",
    pos = { x = 1, y = 2 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.4,
            func = function ()
                play_sound('timpani')
                SMODS.add_card({key="j_meow_vee"})
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return G.jokers~=nil
    end
}