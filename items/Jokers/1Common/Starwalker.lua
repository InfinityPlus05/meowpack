SMODS.Joker {
  key = "starwalker",
  config = {
    extra = {
      mult = 0,
      mult_gain = 15
    }
  },
  loc_txt = {
    name = "Starwalker",
    text = {
      "scored {C:diamonds}diamonds{} have their",
      "enhancements removed and give",
      "this joker {C:mult}+#2#{} mult",
      "{C:inactive}(currently {C:mult}+#1#{C:inactive} mult)",
	    "{s:0.8,C:fff200}\"i am the                   ",
	    "{s:0.8,C:fff200}                   original\"",
    }
  },
  pos = {
    x = 6,
    y = 2
  },
  cost = 3,
  rarity = 1,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.mult, card.ability.extra.mult_gain}}
  end,
  calculate = function(self, card, context)
    if context.before and not context.blueprint then
      local enhanced = {}
      for _, scored_card in ipairs(context.scoring_hand) do
        if next(SMODS.get_enhancements(scored_card)) and not scored_card.debuff and not scored_card.vampired then
          if scored_card:is_suit("Diamonds") then
            enhanced[#enhanced + 1] = scored_card
            scored_card.vampired = true
            scored_card:set_ability('c_base', nil, true)
            G.E_MANAGER:add_event(Event({
              func = function()
                scored_card:juice_up()
                scored_card.vampired = nil
                return true
              end
            }))
          end
        end
      end

      if #enhanced > 0 then
        -- See note about SMODS Scaling Manipulation on the wiki
        card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain * #enhanced
        return {
          message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult } },
          colour = G.C.MULT
        }
      end
    end
    if context.joker_main then
      return {
        mult = card.ability.extra.mult
      }
    end
  end
}