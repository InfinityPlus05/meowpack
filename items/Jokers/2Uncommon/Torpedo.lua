SMODS.Joker {
  key = "torpedo",
  loc_txt = {
    name = "Torpedo",
    text = {
      "This Joker gains {X:mult,C:white}X#1#{} Mult",
      "if all cards held",
      "in hand are {V:1}#3#{}",
      "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
      "{C:inactive,s:0.8}(Suit changes at end of round)",
	    "{s:0.8,C:acde6a}\"A childhood memory is something to be organized.\""
    },
  },
  config = { extra = { gain = 0.15, xmult = 1 } },
  loc_vars = function (self, info_queue, card)
    local suit = (G.GAME.current_round.meow_torpedo_card or {}).suit or 'Spades'
    return { vars = { card.ability.extra.gain, card.ability.extra.xmult, localize(suit, 'suits_plural'), colours = { G.C.SUITS[suit] } } }
  end,
  rarity = 2,
  cost = 7,
  atlas = "JennaJokers",
  pos = { x = 4, y = 1 },
  blueprint_compat = true,
  perishable_compat = false,
  calculate = function (self, card, context)
    if context.before and not context.blueprint then
      local suit = (G.GAME.current_round.meow_torpedo_card or {}).suit or 'Spades'
      local all_suits = true
      for _, playing_card in ipairs(G.hand.cards) do
        if not playing_card:is_suit(suit, nil, true) then
          all_suits = false
          break
        end
      end
      if all_suits then
        SMODS.scale_card(card, {
          ref_table = card.ability.extra,
          ref_value = 'xmult',
          scalar_value = 'gain',
        })
      end
    end
    if context.joker_main then
      return {
        xmult = card.ability.extra.xmult
      }
    end
  end
}