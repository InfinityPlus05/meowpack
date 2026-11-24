SMODS.Joker {
  key = "loop",
  config = {
    extra = {
      hand_size = 2,
    }
  },
  loc_txt = {
    name = "Loop",
    text = {
      "Prevents Death",
      "On Death, {C:attention}-#1#{} Hand",
      "Size permanently",
	    "{s:0.8,C:fb9d9d}\"How can I help you, stardust?\""
    },
  },
  pos = {
    x = 5,
    y = 0
  },
  cost = 7,
  rarity = 3,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.hand_size}}
  end,
  calculate = function(self, card, context)
    if context.end_of_round and context.game_over and context.main_eval then
      G.hand:change_size(-card.ability.extra.hand_size)
      play_sound('meow_loop', 1.05, 0.4)
      card:juice_up()
      return {
        saved = 'meow_saved_by_loop',
        colour = G.C.GREY,
      }
    end
  end
}