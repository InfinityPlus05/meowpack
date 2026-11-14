SMODS.Joker {
  key = "bubble",
  loc_txt = {
    name = "Bubble",
    text = {
    '{C:attention}Queens{} count as all suits,',
    'give {C:money}$#1#{} when scored',
    'and cannot be debuffed',
	  "{s:0.8,C:5a9cef}\"Belly Drum Aqua Jet!\""
    },
  },
  config = { extra = {money = 2} },
  loc_vars = function (self, info_queue, card)
    return { vars = {card.ability.extra.money} }
  end,
  rarity = 4,
  cost = 20,
  atlas = "JennaJokers",
  pos = { x = 0, y = 0 },
  soul_pos = { x = 0, y = 1 },
  blueprint_compat = true,
  calculate = function (self, card, context)
    if context.debuff_card and context.debuff_card:get_id() == 12 then
      return {prevent_debuff = true}
    end    
    if context.individual and context.cardarea == G.play and context.other_card:get_id() == 12 then
      G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.money
      return {
        dollars = card.ability.extra.money,
        func = function() -- This is for timing purposes, this goes after the dollar modification
          G.E_MANAGER:add_event(Event({
            func = function()
              G.GAME.dollar_buffer = 0
              return true
            end
          }))
        end
      }
    end
  end
}

local has_any_suit_ref = SMODS.has_any_suit
function SMODS.has_any_suit(card)
  return has_any_suit_ref(card) or (card:get_id() == 12 and next(SMODS.find_card('j_meow_bubble')))
end