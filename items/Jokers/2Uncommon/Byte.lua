SMODS.Joker {
  key = "byte",
  config = {
    extra = {
      chips = 10,
      mult = 2
    }
  },
  loc_txt = {
    name = "Byte",
    text = {
      "{C:attention}Jokers{} without {C:dark_edition}editions{}",
      "each give {C:chips}+#1#{} Chips",
      'and {C:mult}+#2#{} Mult'
    }
  },
  pos = {
    x = 5,
    y = 1
  },
  cost = 6,
  rarity = 2,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.chips, card.ability.extra.mult}}
  end,
  calculate = function(self, card, context)
    if context.other_joker and not context.other_joker.edition then
      return {
        chips = card.ability.extra.chips,
        mult = card.ability.extra.mult
      }
    end
  end
}