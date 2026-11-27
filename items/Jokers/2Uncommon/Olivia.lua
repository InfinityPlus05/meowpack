SMODS.Joker {
  key = "olivia",
  config = {
    extra = {
      mult = 2,
      mult_mod = -0.4,
      min = 0.4
    }
  },
  loc_txt = {
    name = "Olivia",
    text = {
      '{X:1f2b2d,C:white}X#1#{} Blind Size',
      'when {C:attention}Blind{} is selected',
      '-{X:1f2b2d,C:white}X#2#{} Blind Size',
      'when {C:attention}Boss Blind{} is defeated',
      '{C:inactive}(Minimum {X:1f2b2d,C:white}X#3#{C:inactive} Blind Size)',
	    "{s:0.8,C:b20808}\"If you get the hard stuff out of the",
      "{s:0.8,C:b20808}way, everything becomes much easier.\""
    }
  },
  pos = {
    x = 3,
    y = 2
  },
  cost = 7,
  rarity = 2,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.mult, -1 * card.ability.extra.mult_mod, card.ability.extra.min}}
  end,
  calculate = function(self, card, context)
    if context.setting_blind then
      return {
        xblindsize = card.ability.extra.mult
      }
    end
    if context.end_of_round and context.game_over == false and context.main_eval and context.beat_boss and not context.blueprint then
      -- it went to zero so * 2 just in
      if card.ability.extra.mult <= card.ability.extra.min * 2 then
        return
      else
        SMODS.scale_card(card, {
          ref_table = card.ability.extra,
          ref_value = 'mult',
          scalar_value = 'mult_mod',
        })
      end
    end
  end
}