SMODS.Atlas({
    key = "modicon",
    path = "icon.png",
    px = 34,
    py = 34
})

if MeowCollab.config.og_sprites then
    SMODS.Atlas {
        key = "MeowCollab",
        path = "MeowCollabOG.png",
        px = 71,
        py = 95
    }
else
    SMODS.Atlas {
        key = "MeowCollab",
        path = "MeowCollab.png",
        px = 71,
        py = 95
    }
end

SMODS.Atlas {
    key = "MeowTarot",
    path = "MeowTarot.png",
    px = 71,
    py = 95
}

SMODS.Sound {
    key = "music_GreenStarLake",
    path = "GreenStarLake.ogg",
    sync = false,
    select_music_track = function (self)
        if G.jokers ~= nil then
            for index, value in ipairs(G.jokers.cards) do
                if value.ability.name == "j_meow_gsl" then
                    if G.SETTINGS.SOUND.music_volume < 20 then
                        G.SETTINGS.SOUND.music_volume = 20
                    end
                    if G.SETTINGS.SOUND.volume < 20 then
                        G.SETTINGS.SOUND.volume = 20
                    end
                    return 99999999
                end
            end
        end
        return false
    end
}

SMODS.Sound {
    key = "vee_meow1",
    path = "meow.wav",
    sync = false
}
SMODS.Sound {
    key = "vee_meow2",
    path = "mrrow.wav",
    sync = false
}
SMODS.Sound {
    key = "vee_meow3",
    path = "mrrowow.wav",
    sync = false
}

SMODS.Sound {
    key = "empty",
    path = "empty.wav",
    sync = false
}

SMODS.Sound {
    key = "splat",
    path = "splat.wav",
    sync = false
}

SMODS.Sound {
    key = "emult",
    path = "ExponentialMult.wav",
    sync = false
}

SMODS.Atlas {
    key = "PetAtlas",
    path = "Pet.png",
	px = 71,
	py = 95
}

SMODS.Seal {
    key = "pet",
    loc_txt = {
        name = "Petpet Seal",
        text = {
            "Enhance your cards by petting them!",
            "{X:expmult,C:white}^1.1{} Mult"
        },
        label = "Petpet Seal"
    },
    badge_colour = HEX("E3B5FF"),
    atlas = "PetAtlas",
    pos = { x = 2, y = 0 },
    config = { extra = { last_time = 0 } },
    loc_vars = function (self, info_queue, card)
        return {}
    end,
    calculate = function (self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local meowtable = { "meow!", "mrrrp!", "mrraa!", "purrr!", "mrrrow!", "mrrraow!" }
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
                remove_default_message = true,
                emult = 1.1,
                message = meowtable[math.random(#meowtable)],
                colour = HEX("E3B5FF"),
                sound = meowsound
            }
        end
    end,
    in_pool = function(self, args)
        return G.STATE ~= G.STATES.SMODS_BOOSTER_OPENED
    end
}


SMODS.Consumable {
    key = "mrow",
    set = "Spectral",
    loc_txt = {
        name = "Mrrow",
        text = {
            "Adds a {C:attention}Petpet Seal{}",
            "to a selected card."
        }
    },
    config = { extra = { seal = 'meow_pet' }, max_highlighted = 1 },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
    end,
    atlas = "MeowTarot",
    pos = { x = 0, y = 0 },
    hidden = true,
    soul_rate = 0.020,
    can_repeat_soul = true,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
    draw = function (self, card, layer)
        local pos = { x = 0, y = 0 }
        if MeowCollab.config.lesbian_silly_cat then pos = { x = 1, y = 0 } end
        card.children.center:set_sprite_pos(pos)
    end
}

function SMODS.current_mod.reset_game_globals(run_start)
    if run_start then
        G.GAME.meow_holes = 0
    end

    reset_meow_goated_card()
end

SMODS.current_mod.calculate = function (self, context)
    if context.mod_probability and not context.blueprint then
        return {
            numerator = context.numerator + (G.GAME.meow_holes or 0)
        }
    end
end