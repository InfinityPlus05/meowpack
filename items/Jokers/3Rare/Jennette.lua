SMODS.Joker {
  key = "jennette",
  config = {
    extra = {
      xmult = 1.25,
			xmult_increase = 0.25,
			total_increase = 0,
      max = 3
    }
  },
  loc_txt = {
    name = "Jennette",
    text = {
      'Scored {C:attention}2s{} give {X:mult,C:white}X#1#{} Mult when',
      'scored, increases by {X:mult,C:white}X#2#{} for',
      'every card held in hand',
      '{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)',
      '{C:inactive}(Maxes at {X:mult,C:white}X#4#{C:inactive} Mult)',
	    "{s:0.8,C:d9a2ff}\"Let me help you! With Miss Bun!\"",
    }
  },
  pos = {
    x = 9,
    y = 1
  },
  cost = 9,
  rarity = 3,
  blueprint_compat = true,
  eternal_compat = true,
  perishable_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.xmult, card.ability.extra.xmult_increase, 
    math.min(card.ability.extra.xmult + (card.ability.extra.total_increase or 0), card.ability.extra.max), card.ability.extra.max}}
  end,
  update = function(self, card, dt)
    if not card.area or card.area ~= G.jokers then
      return
    end
    if not (G.GAME and G.hand and G.hand.cards) then
      return
    end

    local handcount = 0
    for i = 1, #G.hand.cards do
      if G.hand.cards[i] then
        handcount = handcount + 1 
      end
    end
	
	  local cards = {}
    for i = 1, #G.hand.highlighted do
      table.insert(cards, G.hand.highlighted[i])
    end

    card.ability.extra.total_increase = (handcount - #cards) * card.ability.extra.xmult_increase
  end,
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play and context.other_card and context.other_card:get_id() == 2 then
      return {
        xmult = math.min(card.ability.extra.xmult + (card.ability.extra.total_increase or 0), card.ability.extra.max)
      }
    end
  end
}