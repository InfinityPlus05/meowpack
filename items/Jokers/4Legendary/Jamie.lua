SMODS.Joker {
  key = "jamie",
  config = {
    extra = {
      hands = 1,
    }
  },
  loc_txt = {
    name = "Jamie",
    text = {
      '{C:attention}Retrigger{} all Jokers',
      'When blind is selected,',
      'lose {C:blue}-#1#{} hand',
	    "{s:0.8,C:16b944}\"Well... It's nice to be back.\""
    }
  },
  pos = {
    x = 0,
    y = 2
  },
  soul_pos = { x = 0, y = 3 },
  cost = 20,
  rarity = 4,
  blueprint_compat = false,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.hands}}
  end,
  in_pool = function (self, args)
    return false
  end,
  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      G.E_MANAGER:add_event(Event({
        func = function()
          if G.GAME.current_round.hands_left > 1 then
            ease_hands_played(-card.ability.extra.hands)
            SMODS.calculate_effect(
              { message = localize { type = 'variable', key = 'meow_hands_minus', vars = { card.ability.extra.hands } } },
              context.blueprint_card or card)
          end
          return true
        end
      }))
    end
    if context.retrigger_joker_check and not context.blueprint then
      return {
        repetitions = 1
      }
    end
  end
}