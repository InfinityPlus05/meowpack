SMODS.Joker {
  key = "trauma",
  config = {
    extra = {
      joker_slots = 1,
      win_ante = 1
    }
  },
  loc_txt = {
    name = "Trauma",
    text = {
      "Sell this Joker to gain",
      "{C:dark_edition}+#1#{} Joker Slot and {C:attention}+#2#{} Win Ante",
	    "{s:0.8,C:000000}\"...\"",
    },
  },
  pos = {
    x = 8,
    y = 1
  },
  cost = 10,
  rarity = 3,
  blueprint_compat = false,
  eternal_compat = false,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.joker_slots, card.ability.extra.win_ante}}
  end,
  calculate = function(self, card, context)
    if context.selling_self and not context.blueprint then
      G.E_MANAGER:add_event(Event({
        func = function()
          if G.jokers then
            G.jokers.config.card_limit = G.jokers.config.card_limit + card.ability.extra.joker_slots
            G.GAME.win_ante = G.GAME.win_ante + card.ability.extra.win_ante
          end
          return true
        end,
      }))
      G.E_MANAGER:add_event(Event({
        func = function()
          card.getting_sliced = true
          card:start_dissolve()
          SMODS.add_card({
            set = 'Joker',
            key = 'j_meow_trauma2',
            edition = 'e_negative',
            stickers = {"eternal"},
            force_stickers = true
          })
          return true
        end
      }))
    end
  end
}

SMODS.Joker {
  key = "trauma2",
  config = {
    extra = {
      sell_cost = 20
    }
  },
  loc_txt = {
    name = "{C:000000}...",
    text = {
	    "{s:0.8,C:585858}\"I warned you.\""
    },
  },
  pos = {
    x = 8,
    y = 1
  },
  cost = -20,
  rarity = 3,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  no_collection = true,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {}}
  end,
  add_to_deck = function (self, card, from_debuff)
    MeowCollab.set_sell_value(card, -card.ability.extra.sell_cost)
  end
}