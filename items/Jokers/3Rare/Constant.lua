SMODS.Joker {
  key = "constant",
  loc_txt = {
    name = "Constant",
    text = {
      "Sell this card to",
      "create an {C:attention}Eternal",
      "{S:1.1,C:purple,E:2}Legendary {C:attention}Joker{}",
      "{C:inactive}(Must have room){}"
    }
  },
  config = { extra = {} },
  loc_vars = function (self, info_queue, card)
		info_queue[#info_queue + 1] = {key = 'eternal', set = 'Other'}
		--info_queue[#info_queue + 1] = {key = 'meow_perishable', set = 'Other', vars = { G.GAME.perishable_rounds }}
    return { vars = {} }
  end,
  rarity = 3,
  cost = 10,
  atlas = "JennaJokers",
  pos = { x = 2, y = 2},
  blueprint_compat = true,
  eternal_compat = false,
  calculate = function (self, card, context)
    if context.selling_self and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit + 1 then
      G.GAME.joker_buffer = G.GAME.joker_buffer + 1
      G.E_MANAGER:add_event(Event({
        func = function() 
          SMODS.add_card{set = 'Joker', legendary = true, force_stickers = {"eternal"} }
          G.GAME.joker_buffer = G.GAME.joker_buffer - 1
          return true
        end
      }))
		end
  end
}