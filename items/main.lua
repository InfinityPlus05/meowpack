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

SMODS.Sound {
    key = "loop",
    path = "CASSETTE_SLOW DOWN SPEED UP_02.ogg",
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

SMODS.Atlas {
    key = "JuneText",
    path = "JuneText.png",
	px = 10,
	py = 10
}

function MeowCollab.emoji(card, x, y, small)
    card.icon = Sprite(0, 0, small and 0.20 or 0.35, small and 0.20 or 0.35, G.ASSET_ATLAS["meow_JuneText"], { x = x or 0, y = y or 0 })
    local element = {
      n = G.UIT.C,
      config = { align = "cm", padding = 0 },
      nodes = {
        { n = G.UIT.O, config = { object = card.icon } },
      }
    }
    return element
end

local function reset_meow_june_card()
  G.GAME.current_round.meow_june_card = { rank = 'Ace', suit = 'Spades', id = 13 }
    local valid_castle_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_suit(playing_card) then
        valid_castle_cards[#valid_castle_cards + 1] = playing_card
      end
    end
    local castle_card = pseudorandom_element(valid_castle_cards,
        'june' .. G.GAME.round_resets.ante)
    if castle_card then
      G.GAME.current_round.meow_june_card.suit = castle_card.base.suit
      G.GAME.current_round.meow_june_card.rank = castle_card.base.value
      G.GAME.current_round.meow_june_card.id = castle_card.base.id
    end
end

local function reset_meow_glitch_card()
  G.GAME.current_round.meow_glitch_card = { suit = 'Spades' }
    local valid_castle_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_suit(playing_card) then
        valid_castle_cards[#valid_castle_cards + 1] = playing_card
      end
    end
    local castle_card = pseudorandom_element(valid_castle_cards,
        'glitch' .. G.GAME.round_resets.ante)
    if castle_card then
      G.GAME.current_round.meow_glitch_card.suit = castle_card.base.suit
    end
end

local function reset_meow_torpedo_card()
  G.GAME.current_round.meow_torpedo_card = { suit = 'Spades' }
    local valid_torpedo_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_suit(playing_card) then
        valid_torpedo_cards[#valid_torpedo_cards + 1] = playing_card
      end
    end
    local torpedo_card = pseudorandom_element(valid_torpedo_cards,
        'torpedo' .. G.GAME.round_resets.ante)
    if torpedo_card then
      G.GAME.current_round.meow_torpedo_card.suit = torpedo_card.base.suit
    end
end

local function reset_meow_mouse_card()
  G.GAME.current_round.meow_mouse_card = { suit = 'Spades' }
    local valid_mouse_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_suit(playing_card) then
        valid_mouse_cards[#valid_mouse_cards + 1] = playing_card
      end
    end
    local mouse_card = pseudorandom_element(valid_mouse_cards,
        'mouse' .. G.GAME.round_resets.ante)
    if mouse_card then
      G.GAME.current_round.meow_mouse_card.suit = mouse_card.base.suit
    end
end

function SMODS.current_mod.reset_game_globals(run_start)
    if run_start then
        G.GAME.meow_holes = 0
    end

    reset_meow_goated_card()
    reset_meow_glitch_card()
    reset_meow_torpedo_card()
    reset_meow_mouse_card()
    reset_meow_june_card()
end

SMODS.current_mod.calculate = function (self, context)
    if context.mod_probability and not context.blueprint then
        return {
            numerator = context.numerator + (G.GAME.meow_holes or 0)
        }
    end
end

local init_game_object_ref = Game.init_game_object
function Game.init_game_object(self)
  local ret = init_game_object_ref(self)

  ret.meow = {
    last_sold_joker = nil
  }

  return ret
end

function MeowCollab.set_sell_value(card, amount)
  if not card.set_cost then return end
  card.ability.meow_forced_base_sell_cost = amount
  card.ability.extra_value = 0
  card:set_cost()
end

-- Returns a table that can be inserted into info_queue to show all suits of the provided type
--- @param type string
--- @return table
function MeowCollab.suit_tooltip(type)
  local suits = {}
  for i, v in pairs(SMODS.Suits) do
    if type == v.shade then suits[#suits + 1] = i end
  end

  local key = 'meow_' .. type .. '_suits'

  -- If any modded suits were loaded, we need to dynamically
  -- add them to the localization table
  local visible_suits = {}
  for _, suit in ipairs(suits) do
    if not (
      next(SMODS.find_mod("Bunco"))
      and not (G.GAME and G.GAME.Exotic)
      and (suit == "bunc_Fleurons" or suit == "bunc_Halberds")
    ) then
      visible_suits[#visible_suits + 1] = suit
    end
  end

  local text = {}
  local line = ""
  local text_parsed = {}
  local colours = {}

  for visible_i, suit in ipairs(visible_suits) do
    colours[#colours + 1] = G.C.SUITS[suit] or G.C.IMPORTANT

    line = line .. "{V:" .. visible_i .. "}" .. localize(suit, 'suits_plural') .. "{}"

    if visible_i < #visible_suits then
      line = line .. ", "
    end

    if #line > 25 then
      text[#text + 1] = line
      line = ""
    end
  end

  if #line > 0 then
    text[#text + 1] = line
  end

  for _, v in ipairs(text) do
    text_parsed[#text_parsed + 1] = loc_parse_string(v)
  end

  G.localization.descriptions.Other[key].text = text
  G.localization.descriptions.Other[key].text_parsed = text_parsed

  return {
    set = 'Other',
    key = key,
    vars = {
      colours = colours
    }
  }
end