SMODS.Gradient {
    key = "depths",
    colours = {
        HEX("302573"),
        HEX("675CA9"),
        HEX("9893B8")
    },
    cycle = 10
}

SMODS.Rarity {
    key = "depths",
    loc_txt = {
        name = "DEPTHS"
    },
    pools = {
        ["Joker"] = true,
    },
    badge_colour = loc_colour("meow_depths", HEX("675CA9")),
    default_weight = 0.0005
}

SMODS.Joker {
    key = "thelagmonster",
    loc_txt = {
        name = "THE LAG MONSTER",
        text = {
            "THE LAG MONSTER,",
            "SHALL RISE WHEN FRAMES DO FALL"
        }
    },
    no_collection = true,
    config = { extra = { xmult = 1 } },
    loc_vars = function (self, info_queue, card)
    end,
    rarity = "meow_depths",
    cost = 10,
    atlas = "MeowCollabNew",
    pos = { x = 8, y = 0 },
    soul_pos = { x = 8, y = 1 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.joker_main then
            if G.GAME.meow_lag_steps ~= nil then
                return {
                    xmult = G.GAME.meow_lag_steps * (41/6),
                    colour = loc_colour("meow_depths", HEX("675CA9"))
                }
            end
        end
    end
}

G.FUNCS.meow_lag = function (e)
    G.GAME.meow_fps = math.max(G.GAME.meow_fps - 10, 5)
    if G.GAME.meow_lag_steps == nil then G.GAME.meow_lag_steps = 0 end
    G.GAME.meow_lag_steps = G.GAME.meow_lag_steps + 1

    local card = e.config.ref_table
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
        play_sound('tarot1')
        if card then card:juice_up(0.8, 0.5) end
        G.TAROT_INTERRUPT_PULSE = true
        return true end }))
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.9, func = function()
        play_sound('tarot1')
        if card then card:juice_up(0.8, 0.5) end
        return true end }))
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.9, func = function()
        play_sound('tarot1')
        if card then card:juice_up(0.8, 0.5) end
        G.TAROT_INTERRUPT_PULSE = nil
        return true end }))
    delay(1.3)
end

local can_lag = function (any_state, skip_check)
    if not skip_check and ((G.play and #G.play.cards > 0) or
        (G.CONTROLLER.locked) or
        (G.GAME.STOP_USE and G.GAME.STOP_USE > 0))
        then  return false end
    if G.STATE ~= G.STATES.HAND_PLAYED and G.STATE ~= G.STATES.DRAW_TO_HAND and G.STATE ~= G.STATES.PLAY_TAROT or any_state then
        return G.GAME.meow_fps > 5
    end
    return false
end

G.FUNCS.meow_can_lag = function (e)
    if can_lag() then 
        e.config.colour = loc_colour("meow_depths", HEX("675CA9"))
        e.config.button = 'meow_lag'
    else
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
    end
end

--G.GAME.meow_fps = 60
meow_min_dt = 1/60
meow_next_time = love.timer.getTime()

local update_old = love.update
love.update = function(dt)
    if next(SMODS.find_card("j_meow_thelagmonster", true))~=nil and G.GAME~=nil then
        if G.GAME.meow_fps == nil then G.GAME.meow_fps = 60 end
        meow_min_dt = 1/G.GAME.meow_fps
        meow_next_time = meow_next_time + meow_min_dt
    end

    update_old(dt)
end

local draw_old = love.draw
love.draw = function()
    draw_old()

    if next(SMODS.find_card("j_meow_thelagmonster", true))~=nil and G.GAME~=nil then
        local cur_time = love.timer.getTime()
        if meow_next_time <= cur_time then
        meow_next_time = cur_time
        return
        end
        love.timer.sleep(meow_next_time - cur_time)
    end
end