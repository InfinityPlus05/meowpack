SMODS.Consumable {
  key = "mysat3",
  set = "Orb",
  loc_txt = {
    name = "mysat3",
    text = {
      "enhances {C:attention}#1#{} cards",
      "to {C:attention}#2#s{}",
    }
  },
  config = { max_highlighted = 2, mod_conv = 'm_meow_dawn' },
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
    return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
  end,
  atlas = "Orbs",
  pos = { x = 4, y = 2 },
  display_size = { w = 71, h = 71 },  
}


SMODS.Enhancement {
  key = 'dawn',
  atlas = "JennaEnhancements",
  pos = { x = 3, y = 0 },
  config = { extra = { mult = 1.5 } },
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = MeowCollab.suit_tooltip('light')
    return {
      vars = {
        card.ability.extra.mult
      }
    }
  end,
  shatters = true,
  calculate = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play then
      local bad_suit = false
      for _, q in ipairs(context.scoring_hand) do
        if q:is_suit_shade("light") then bad_suit = true end
      end
      if not bad_suit then
        return {
          xchips = card.ability.extra.mult
        }
      end
    end
    if context.destroy_card and context.cardarea == G.hand and context.destroy_card == card then
      return { remove = true }
    end
  end
}