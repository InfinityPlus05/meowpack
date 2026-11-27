SMODS.Joker {
  key = "niko",
  config = {
    extra = {
    }
  },
  loc_txt = {
    name = "Niko",
    text = {
      "{C:attention}Glass cards{} with",
      "a {C:meow_light_suit}light suit{}",
      "cannot break",
	    "{s:0.8,C:4c22b5}\"Not a cat!\""
    },
  },
  pos = {
    x = 6,
    y = 0
  },
  cost = 6,
  rarity = 2,
  blueprint_compat = false,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
    info_queue[#info_queue + 1] = MeowCollab.suit_tooltip('light')
    return {vars = {}}
  end,
  in_pool = function (self, args)
    for _, playing_card in ipairs(G.playing_cards or {}) do
      if SMODS.has_enhancement(playing_card, 'm_glass') then
        return true
      end
    end
  end,
  calculate = function(self, card, context)
		if context.mod_probability and not context.blueprint and context.identifier == "glass"
    and context.trigger_obj and context.trigger_obj:is_suit_shade('light') then
			return {
				numerator = 0
			}
    end
  end
}