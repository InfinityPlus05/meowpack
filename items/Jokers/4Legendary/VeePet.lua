SMODS.Joker {
    key = "veepet",
    loc_txt = {
        name = "Vee Pet",
        text = {
            "{X:meow_emult,C:white}^#1#{} Mult",
            "Gains {X:meow_emult,C:white}^#2#{} Mult for each",
	    "{V:1}Veemowo{} that meows this round",
            "{C:inactive}(Currently {X:meow_emult,C:white}^#3#{C:inactive} Mult)",
	    "{C:red,s:0.8}KILL VEE KILL VEE KILL VEE KILL VEE"
        }
    },
    config = { extra = { start = 1.25, gain = 0.25, current = 1.25, last_time = 0 } },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.j_meow_vee
        return {
            vars = {
                card.ability.extra.start,
                card.ability.extra.gain,
                card.ability.extra.current,
                colours = {
                    HEX("E05CF7")
                }
            }
        }
    end,
    rarity = 4,
    atlas = "MeowCollab",
    pos = { x = 6, y = 0 },
    blueprint_compat = true,
    cost = 10,
    calculate = function (self, card, context)
        if context.joker_main then
            return {
                remove_default_message = true,
                mult = math.floor((mult ^ card.ability.extra.current) - mult),
                message = "^" .. card.ability.extra.current,
                colour = G.C.UI.TEXT_DARK,
                sound = "meow_emult"
            }
        end

        if context.other_joker then
            if context.other_joker.config.center_key == "j_meow_vee" and not context.blueprint then
                card.ability.extra.current = card.ability.extra.current + card.ability.extra.gain
                return {
                    message = "Upgrade"
                }
            end
        end

        if context.end_of_round and context.cardarea == G.jokers and not context.blueprint then
            card.ability.extra.current = card.ability.extra.start
            return {
                message = "Reset"
            }
        end

    end,
    draw = function (self, card, layer)
        if os.clock() - card.ability.extra.last_time > 0.04 then
            local new_pos = {}

            new_pos = card.children.center.sprite_pos
            new_pos.x = new_pos.x + 1
            if new_pos.x >= 11 and new_pos.y == 0 then
                new_pos = { x = 6, y = 1 }
            end
            if new_pos.x >= 11 and new_pos.y == 1 then
                new_pos = { x = 6, y = 0 }
            end
            card.children.center:set_sprite_pos(new_pos)
            --print(card.children.center.atlas)
        end
    end,
    in_pool = function (self, args)
        if G.jokers then
            for _, card in ipairs(G.jokers.cards or {}) do
                if card.ability.name == "j_meow_vee" then
                    return true
                end
            end
        end
        return false
    end
}