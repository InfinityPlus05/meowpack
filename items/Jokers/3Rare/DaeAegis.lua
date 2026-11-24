SMODS.Joker {
  key = "aegis",
  config = {
    extra = {
      chips = 0
    }
  },
  loc_txt = {
    name = "Aegis",
    text = {
      "{C:red,E:2}All face cards are debuffed{}",
      "When a face card is played,",
      "its {C:blue}chips{} are added to this Joker",
      "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
      "{C:inactive}(#1#/100..?)",
	    "{s:0.8,C:d3d3d3}\"Why do you want to love her?\""
    },
  },
  pos = {
    x = 6,
    y = 1
  },
  cost = 7,
  rarity = 2,
  blueprint_compat = true,
  eternal_compat = false,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {card.ability.extra.chips}}
  end,
  in_pool = function (self, args)
    return not next(SMODS.find_card("j_meow_daedalus"))
  end,
  calculate = function(self, card, context)
    if context.debuff_card and context.debuff_card:is_face(true) and #SMODS.find_card("j_chicot", false) == 0 then
      return { debuff = true }
    end
    if context.before and not context.blueprint then
      for _, played_card in ipairs(context.full_hand or {}) do
        if played_card:is_face(true) then
          local chips = played_card:get_chip_bonus()
          SMODS.scale_card(card, {
            ref_table = card.ability.extra,
            ref_value = 'chips',
            scalar_table = { bonus = chips },
            scalar_value = 'bonus',
            no_message = true
          })
        end
      end
    end
    if context.joker_main then
      return {
        chips = card.ability.extra.chips
      }
    end
    if context.after and not context.blueprint and context.cardarea == G.jokers and not context.blueprint and card.ability.extra.chips >= 100 then
      G.E_MANAGER:add_event(Event({
        func = function()
          card.getting_sliced = true
          card:start_dissolve()
          SMODS.add_card({
            set = 'Joker',
            key = 'j_meow_daedalus',
            edition = card.edition,
            stickers = {"eternal"},
            force_stickers = true
          })
          return true
        end
      }))
    end
  end
}