SMODS.Consumable {
  key = "mysat2",
  set = "Orb",
  loc_txt = {
    name = "mysat2",
    text = {
      "enhances {C:attention}#1#{} cards",
      "to {C:attention}#2#s{}",
    }
  },
  config = { max_highlighted = 2, mod_conv = 'm_meow_storyteller' },
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
    return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
  end,
  atlas = "Orbs",
  pos = { x = 4, y = 1 },
  display_size = { w = 71, h = 71 },  
}

SMODS.Enhancement {
  key = 'storyteller',
  atlas = "JennaEnhancements",
  pos = { x = 1, y = 0 },
  config = { extra = { mult_mod = 20 } },
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.mult_mod
      }
    }
  end,
  calculate = function(self, card, context)
    if context.main_scoring and context.cardarea == G.play then
      local suits = {}
      for k, _ in pairs(SMODS.Suits) do
        suits[k] = 0
      end

      for _, card in ipairs(context.scoring_hand) do
        if not SMODS.has_any_suit(card) then
          for suit, count in pairs(suits) do
            if card:is_suit(suit) and count == 0 then
              suits[suit] = count + 1
              break
            end
          end
        end
      end
      for _, card in ipairs(context.scoring_hand) do
        if SMODS.has_any_suit(card) then
          for suit, count in pairs(suits) do
            if card:is_suit(suit) and count == 0 then
              suits[suit] = count + 1
              break
            end
          end
        end
      end
      local num_suits = 0
      for _, v in pairs(suits) do
        if v > 0 then num_suits = num_suits + 1 end
      end

      return {
        chips = num_suits * card.ability.extra.mult_mod
      }
    end
  end
}