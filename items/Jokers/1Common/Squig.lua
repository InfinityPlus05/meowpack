SMODS.Joker {
  key = "squig",
  config = {
    extra = {
    }
  },
  loc_txt = {
    name = "Squig",
    text = {
      "Retrigger scored {C:attention}#1#s{},",
      "{C:attention}#2#s{}, and {C:attention}#3#s{}"
    }
  },
  pos = {
    x = 8,
    y = 2
  },
  cost = 5,
  rarity = 1,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = "JennaJokers",
  loc_vars = function(self, info_queue, card)
    return {vars = {localize("4", 'ranks'), localize("Ace", 'ranks'), localize("3", 'ranks')}}
  end,
  calculate = function(self, card, context)
    if context.cardarea == G.play and context.repetition and not SMODS.has_no_rank(context.other_card)
    and (context.other_card:get_id() == 14 or context.other_card:get_id() == 4 or context.other_card:get_id() == 3) then
      return {
        repetitions = 1
      }
    end
  end,
}