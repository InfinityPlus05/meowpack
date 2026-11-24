SMODS.Joker {
  key = "redacted",
  config = {
    extra = {
    }
  },
  loc_txt = {
    name = "██████",
    text = {
      "Prevents {C:attention}Jokers{} from",
      "appearing in the shop",
	    "{s:0.8,C:800c0c}\"HEHEHEHE we don't have time for those idiots!\"",
    },
  },
  pos = {
    x = 9,
    y = 0
  },
  cost = 4,
  rarity = 1,
  blueprint_compat = false,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  add_to_deck = function(self, card, from_debuff)
		G.GAME.joker_rate = 0
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.joker_rate = 20
	end,
}