SMODS.Joker {
  key = "mouse",
  loc_txt = {
    name = "Mouse",
    text = {
      "{V:1}#1#{} are drawn face down",
      "and give {C:money}$#2#{} when scored",
      "{C:inactive,s:0.8}(Suit changes at end of round)",
	    "{s:0.8,C:6a6416}\"loud noise scary noise hide from the scary noise\""
    },
  },
  config = { extra = { money = 3 } },
  loc_vars = function (self, info_queue, card)
    local suit = (G.GAME.current_round.meow_mouse_card or {}).suit or 'Spades'
    return { vars = { localize(suit, 'suits_plural'), card.ability.extra.money, colours = { G.C.SUITS[suit] } } }
  end,
  rarity = 2,
  cost = 6,
  atlas = "JennaJokers",
  pos = { x = 4, y = 2 },
  blueprint_compat = true,
  calculate = function (self, card, context)
    if context.individual and context.cardarea == G.play and
      context.other_card:is_suit((G.GAME.current_round.meow_mouse_card or {}).suit or 'Spades') then
      return {
        dollars = card.ability.extra.money,
        message_card = context.other_card,
        juice_card = context.blueprint_card or card
      }
    end
  end
}

local stay_flipped_ref = Blind.stay_flipped
function Blind.stay_flipped(self, area, card)
  if area == G.hand then
    local _, mouse = next(SMODS.find_card('j_meow_mouse'))
    if mouse and card:is_suit((G.GAME.current_round.meow_mouse_card or {}).suit or 'Spades') then
      return true
    end
  end

  return stay_flipped_ref(self, area, card)
end