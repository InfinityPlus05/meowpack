SMODS.Joker {
  key = "beepboop",
  loc_txt = {
    name = "Beep Boop",
    text = {
      'Gives {C:mult}mult{} equal to the',
      '{C:green,E:1,S:1.1}Binary Number{} your hand makes',
      '{C:inactive}(Odds count as 1s, Evens count as 0s)',
      '{C:inactive}(2A542 = 01100 = 12)',
	    "{s:0.8,C:09e9e9}\"Jenna has entered read-write mode.\"",
    },
  },
  config = { extra = {} },
  loc_vars = function (self, info_queue, card)
    return { vars = {} }
  end,
  rarity = 1,
  cost = 5,
  atlas = "JennaJokers",
  pos = { x = 2, y = 0 },
  blueprint_compat = true,
  calculate = function (self, card, context)
    if context.joker_main then
      local binary_string = ""
      for i = 1, #context.scoring_hand do
        local id = context.scoring_hand[i]:get_id()
        if id <= 10 and id >= 0 then
          if id % 2 == 0 then
            binary_string = binary_string .. "0"
          else
            binary_string = binary_string .. "1"
          end
        elseif id == 14 then
          binary_string = binary_string .. "1"
        else
          binary_string = binary_string .. "0"
        end
      end
      local mult = tonumber(binary_string, 2)
      SMODS.calculate_effect({
        message = "["..binary_string.."]",
        colour = G.C.RED,
        card = context.blueprint_card or card,
      })
      return {
        mult = mult
      }
    end
  end
}