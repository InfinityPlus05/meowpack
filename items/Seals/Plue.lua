SMODS.Seal {
    key = "plue",
    loc_txt = {
        name = "Plue Seal",
        label = "Plue Seal",
        text = {
            "Retrigger this card's",
            "{C:attention}held in hand{} abilities",
            "{C:attention}two {}({C:attention}2{}) times"
        }
    },
    atlas = "PetAtlas",
    pos = { x = 0, y = 1 },
    badge_colour = HEX('57AC88'),
    calculate = function (self, card, context)
        if context.repetition and context.cardarea == G.hand and (next(context.card_effects[1]) or #context.card_effects > 1) then
            return {
                repetitions = 2
            }
        end
    end
}