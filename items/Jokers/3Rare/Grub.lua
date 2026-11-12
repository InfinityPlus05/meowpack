SMODS.Joker {
    key = "grub",
    loc_txt = {
        name = "Grub",
        text = {
            "{C:green}#2# in 20{} chance to give {X:mult,C:white}X5{} Mult",
            "{C:green}#1# in 20{} chance to give {B:1,C:edition}/5{} Mult",
	    "{C:inactive,s:0.8}\"oops i tripped\"{}"
        }
    },
    config = { extra = { odds = 20 } },
    loc_vars = function (self, info_queue, card)
        return {vars = {
            G.GAME.probabilities.normal,
            card.ability.extra.odds - G.GAME.probabilities.normal,
            colours = {
                HEX("735CF7")
            }
        }}
    end,
    rarity = 3,
    atlas = "MeowCollab",
    pos = { x = 3, y = 0 },
    blueprint_compat = true,
    cost = 9,
    calculate = function (self, card, context)
        if context.joker_main then
            if pseudorandom('meow-meow-meow') < G.GAME.probabilities.normal/card.ability.extra.odds then
                return {
                    remove_default_message = true,
                    xmult = 0.2,
                    message = "/10",
                    colour = HEX("735CF7")
                }
            else
                return {
                    xmult = 5
                }
            end
        end

        if context.selling_self then
            return {
                remove_default_message = true,
                message = "yippee"
            }
        end
    end
}