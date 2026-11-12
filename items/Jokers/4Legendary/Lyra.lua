--[[
SMODS.Joker {
    key = "lyra",
    loc_txt = {
        name = "Scarlet",
        text = {
            "Played Wild Cards have a {C:green}1 in #1#{} chance to give {C:blue}+#2#{} hand",
            "If you have Flower Pot, Wild cards are retriggered twice,",
            "and played cards become Wild cards before scoring"
        }
    },
    config = { extra = { odds = 4, hands = 1, repetitions = 2 } },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        return { vars = { card.ability.extra.odds, card.ability.extra.hands } }
    end,
    rarity = 4,
    cost = 10,
    atlas = "MeowCollabNew",
    pos = { x = 2, y = 0 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_wild') and pseudorandom('lyra') < G.GAME.probabilities.normal/card.ability.extra.odds then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        ease_hands_played(card.ability.extra.hands)
                        SMODS.calculate_effect(
                            { message = localize { type = 'variable', key = 'a_hands', vars = { card.ability.extra.hands } } },
                            context.blueprint_card or card)
                        return true
                    end,
                    blockable = false
                }))
        end

        -- flower pot shenanigans
        if G.jokers ~= nil then
            for index, value in ipairs(G.jokers.cards) do
                if value.ability.name == "Flower Pot" then
                    -- wildify
                    if context.before and context.main_eval and not context.blueprint then
                        local faces = 0
                        for _, scored_card in ipairs(context.scoring_hand) do
                            faces = faces + 1
                            scored_card:set_ability('m_wild', nil, true)
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    scored_card:juice_up()
                                    return true
                                end
                            }))
                        end
                        if faces > 0 then
                            return {
                                message = "Wild!",
                                colour = G.C.MONEY
                            }
                        end
                    end
                    -- repetitions
                    if context.cardarea == G.play and context.repetition and not context.repetition_only and
                        SMODS.has_enhancement(context.other_card, 'm_wild') then
                            return {
                                message = 'Again!',
                                repetitions = 2,
                                card = card
                            }
                    end
                end
            end
        end
    end
}
]]