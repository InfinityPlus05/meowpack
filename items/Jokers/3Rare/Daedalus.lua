SMODS.Joker {
  key = "daedalus",
  config = {
    extra = {
    }
  },
  loc_txt = {
    name = "Daedalus",
    text = {
      "Scored face cards are",
      "{C:attention}destroyed{}, and their",
      "{C:chips}Chip value{} are added as {C:mult}Mult{}",
      "to all cards held in hand",
	    "{s:0.8,C:585858}\"Trauma should remain buried and forgotten forever.\""
    },
  },
  pos = {
    x = 7,
    y = 1
  },
  soul_pos = {
    x = 7,
    y = 2
  },
  cost = 10,
  rarity = 3,
  blueprint_compat = false,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  in_pool = function (self, args)
    return false
  end,
  loc_vars = function(self, info_queue, card)
    return {vars = {}}
  end,
  calculate = function(self, card, context)
    if not context.blueprint and context.destroy_card and context.destroy_card:is_face(true) and (context.cardarea == G.play or context.cardarea == 'unscored') then
      for i = 1, #G.hand.cards do
        G.hand.cards[i].ability.perma_mult = (G.hand.cards[i].ability.perma_mult or 0)
        + context.destroy_card:get_chip_bonus()
      end
      if context.destroy_card == context.full_hand[#context.full_hand] then
        for i = 1, #G.hand.cards do
          local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
          G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.15,
            func = function()
              play_sound('card1', percent)
              G.hand.cards[i]:juice_up(0.3, 0.3)
              return true
            end
          }))
        end
        return {
          remove = true,
          message = localize('meow_destroyed_ex'),
          colour = G.C.RED
        }
      else
        return {
          remove = true,
        }
      end
    end
  end
}