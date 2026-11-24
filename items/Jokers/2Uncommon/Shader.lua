SMODS.Joker {
  key = "shader",
  config = {
    extra = {
      current_slot = 1
    }
  },
  loc_txt = {
    name = "Shader",
    text = {
      "Copies a random {C:attention}Joker Slot",
      "on Blind select",
	    "{s:0.8,C:0b0023}\"Hmm... What to be today?~\"",
    },
  },
  pos = {
    x = 8,
    y = 0
  },
  cost = 7,
  rarity = 2,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    if card.area and card.area == G.jokers then
      local other_joker = G.jokers.cards[card.ability.extra.current_slot] and G.jokers.cards[card.ability.extra.current_slot] or nil
      local compatible = other_joker and other_joker ~= card and other_joker.config.center.blueprint_compat
      local main_end = {
        {
          n = G.UIT.C,
          config = { align = "bm", minh = 0.4 },
          nodes = {
            {
              n = G.UIT.C,
              config = { ref_table = card, align = "m", colour = compatible and mix_colours(G.C.GREEN, G.C.JOKER_GREY, 0.8) or mix_colours(G.C.RED, G.C.JOKER_GREY, 0.8), r = 0.05, padding = 0.06 },
              nodes = {
                { n = G.UIT.T, config = { text = ' ' .. localize('k_' .. (compatible and 'compatible' or 'incompatible')) .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.32 * 0.8 } },
              }
            }
          }
        }
      }
      return { main_end = main_end, vars = {card.ability.extra.current_slot} }
    end
  end,
  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      card.ability.extra.current_slot = pseudorandom("shader_slot", 0, #G.jokers.cards)
    end
    local other_joker = G.jokers.cards[card.ability.extra.current_slot] and G.jokers.cards[card.ability.extra.current_slot] or nil
    local ret = SMODS.blueprint_effect(card, other_joker, context)
    if ret then
      ret.colour = G.C.DARK_EDITION
    end
    return ret
  end
}