SMODS.Joker {
  key = "seth",
  config = {
    extra = {
    }
  },
  loc_txt = {
    name = "Seth",
    text = {
      "When {C:attention}Blind{} is selected,",
      "set hands to {C:blue}1{} and gain",
      "{C:red}+2{} discards for every hand lost",
	    "{s:0.8,C:ba48ae}\"I have the perfect tactic!\"",
    }
  },
  pos = {
    x = 5,
    y = 2
  },
  cost = 5,
  rarity = 2,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {}}
  end,
  calculate = function(self, card, context)
     if context.setting_blind then
      G.E_MANAGER:add_event(Event({
        func = function()
          local things_left = 2 * (G.GAME.current_round.hands_left - 1)
          ease_discard(things_left)
          ease_hands_played((-G.GAME.current_round.hands_left + 1))
          SMODS.calculate_effect(
            { message = localize { type = 'variable', key = 'meow_a_discards', vars = { things_left } } },
            context.blueprint_card or card)
          return true
        end
      }))
      return nil, true -- This is for Joker retrigger purposes
    end
  end
}