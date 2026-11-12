SMODS.Joker {
    key = "vee",
    loc_txt = {
        name = "Veemowo",
        text = {
            "{V:1,E:1}mrrrow{}!"
        }
    },
    config = {},
    loc_vars = function (self, info_queue, card)
        return { vars = { colours = { HEX("E05CF7") }} }
    end,
    rarity = 3,
    atlas = "MeowCollab",
    pos = { x = 2, y = 0 },
    blueprint_compat = true,
    perishable_compat = false,
    cost = 0,
    add_to_deck = function (self, card, from_debuff)
        if not from_debuff then
            G.jokers:change_size(1)
            card:set_eternal(true)
            card.ability.extra_value = 99999998
            card:set_cost()
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.jokers:change_size(-1)
        end
    end,
    calculate = function (self, card, context)
        if context.joker_main then
            local var = math.random(3)
            local meowsound = ""
            if var == 1 then
                meowsound = "meow_vee_meow1"
            end
            if var == 2 then
                meowsound = "meow_vee_meow2"
            end
            if var == 3 then
                meowsound = "meow_vee_meow3"
            end
            
            return {
                message = "mrrrow!",
                colour = HEX("E05CF7"),
                sound = meowsound
            }
        end

        if context.selling_self then
            G.E_MANAGER:add_event(  -- i love stealing from other peoples mods
                Event({
                    trigger = "after",
                    delay = 0.2,
                    func = function()
                        G.STATE = G.STATES.GAME_OVER
                        if not G.GAME.won and not G.GAME.seeded and not G.GAME.challenge then
                            G.PROFILES[G.SETTINGS.profile].high_scores.current_streak.amt = 0
                        end
                        G:save_settings()
                        G.FILE_HANDLER.force = true
                        G.STATE_COMPLETE = false
                        return true
                    end,
                }),
                "other"
			)
        end
    end,
    in_pool = function (self, args)
        return true, { allow_duplicates = true }
    end
}

local old = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function (card)
    if card.ability.name == "j_meow_vee" then return true end
    return old(card)
end