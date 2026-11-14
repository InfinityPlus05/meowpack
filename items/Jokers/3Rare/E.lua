SMODS.Joker {
  key = "e",
  loc_txt = {
    name = "E",
    text = {
      "{X:mult,C:white}X#1#{} Mult",
      "{C:attention}-#2#{} hand size",
    }
  },
  config = { extra = { xmult = 6.9, hand_size = 3 } },
  loc_vars = function (self, info_queue, card)
    return { vars = {card.ability.extra.xmult, card.ability.extra.hand_size} }
  end,
  rarity = 3,
  cost = 7,
  atlas = "JennaJokers",
  pos = { x = 1, y = 2 },
  blueprint_compat = true,
  calculate = function (self, card, context)
    if context.joker_main then
      return {
        xmult = card.ability.extra.xmult
      }
    end
  end,
  add_to_deck = function(self, card, from_debuff)
    G.hand:change_size(-card.ability.extra.hand_size)
  end,
  remove_from_deck = function(self, card, from_debuff)
    G.hand:change_size(card.ability.extra.hand_size)
  end,
}