SMODS.Joker {
  key = "attente",
  config = {
    extra = {
      multiplier = 0.5,
      rounds = 0
    }
  },
  loc_txt = {
    name = "Attente",
    text = {
      "When {C:attention}Blind{} is selected,",
      "destroy Joker to the right",
      "and gain {C:money}X#1#{} of",
      "its sell value as money",
      "{C:inactive}(#2#/6..?)",
	    "{s:0.8,C:0d3e1b}\"You replaced me.\""
    },
  },
  pos = {
    x = 7,
    y = 0
  },
  cost = 7,
  rarity = 3,
  blueprint_compat = false,
  eternal_compat = false,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.multiplier, card.ability.extra.rounds}}
  end,
  in_pool = function (self, args)
    return not next(SMODS.find_card("j_meow_jamie"))
  end,
  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      local my_pos = nil
      for i = 1, #G.jokers.cards do
        if G.jokers.cards[i] == card then
          my_pos = i
          break
        end
      end
      if my_pos and G.jokers.cards[my_pos + 1] and not SMODS.is_eternal(G.jokers.cards[my_pos + 1], card) and not G.jokers.cards[my_pos + 1].getting_sliced then
        local sliced_card = G.jokers.cards[my_pos + 1]
        SMODS.calculate_effect({
          dollars = card.ability.extra.multiplier * sliced_card.sell_cost,
        }, context.blueprint_card or card)
        SMODS.destroy_cards(sliced_card)
        card.ability.extra.rounds = card.ability.extra.rounds + 1
        if card.ability.extra.rounds >= 6 then
          G.E_MANAGER:add_event(Event({
            func = function()
              card.getting_sliced = true
              card:start_dissolve()
              SMODS.add_card({
                set = 'Joker',
                key = 'j_meow_jamie',
                edition = card.edition,
              })
              return true
            end
          }))
        else
          return {
            message = (card.ability.extra.rounds < 6) and
              (card.ability.extra.rounds .. '/6') or
              localize('k_active_ex'),
            colour = G.C.FILTER
          }
        end
      end
    end
  end
}