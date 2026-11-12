SMODS.Joker {
    key = "yuri",
    loc_txt = {
        name = "Bug-Horse Yuri",
        text = {
            "{X:mult,C:white}X#1#{} Mult if",
            "played hand contains",
            "a {C:hearts}Heart{} card and",
            "a {C:spades}Spade{} card"
        }
    },
    config = { extra = { mult = 2 } },
    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    rarity = 1,
    atlas = "MeowCollab",
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    cost = 6,
    calculate = function (self, card, context)
        if context.joker_main then
            local s = false
            local h = false
            for _, card in ipairs(G.play.cards) do
                if card:is_suit("Hearts", true) then
                    h = true
                end
                if card:is_suit("Spades", true) then
                    s = true
                end
            end
            if s and h then
                return {
                    xmult = card.ability.extra.mult
                }
            else
                return {
                    message = ":lesbian_broken_heart:"
                }
            end
        end
    end
}