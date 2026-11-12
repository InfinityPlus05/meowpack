SMODS.Joker {
    key = "goated",
    blueprint_compat = true,
    loc_txt = {
        name="GOATED Joker",
        text={
            "Each played card with",
            "{V:1}#2#{} suit gives",
            "{X:mult,C:white} X#1# {} Mult when scored,",
            "{s:0.8}suit changes at end of round",
            "{s:0.8,C:dark_edition}based on the cards in your deck",
        }
    },
    rarity = 3,
    cost = 8,
    atlas = "MeowCollabNew",
    pos = { x = 5, y = 1 },
    config = { extra = { xmult = 1.5 } },
    loc_vars = function(self, info_queue, card)
        local suit = (G.GAME.current_round.meow_goated_card or {}).suit or 'Spades'
        return { vars = { card.ability.extra.xmult, localize(suit, 'suits_singular'), colours = { G.C.SUITS[suit] } } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit(G.GAME.current_round.meow_goated_card.suit) then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end
}

reset_meow_goated_card = function()
    G.GAME.current_round.meow_goated_card = { suit = 'Spades' }
    local valid_goated_cards = {}
    for _, playing_card in ipairs(G.playing_cards) do
        if not SMODS.has_no_suit(playing_card) then
            valid_goated_cards[#valid_goated_cards + 1] = playing_card
        end
    end
    local goated_card = pseudorandom_element(valid_goated_cards,
        'meow_goated' .. G.GAME.round_resets.ante)
    if goated_card then
        G.GAME.current_round.meow_goated_card.suit = goated_card.base.suit
    end
end

