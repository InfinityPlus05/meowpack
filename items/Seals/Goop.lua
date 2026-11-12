if next(SMODS.find_mod("Fluidity"))~=nil then return end

SMODS.Seal {
    key = "goop",
    loc_txt = {
        name = "Goop Seal",
        label = "Goop Seal",
        text = {
            "{C:white,X:meow_goop}X1.538920983{} Mult if held in hand",
            "#1# in 4.2024769 chance to {E:2,C:meow_goop}goop{} your score",
            "#1# in #2# chance to {E:2,C:meow_goop}spread{} at end of round"
        }
    },
    loc_vars = function (self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, 1, 3,
            'THEGOOPCONSUMES')
        return {
            vars = {
                num, denom
            }
        }
    end,
    badge_colour = HEX("65376A"),
    atlas = "PetAtlas",
    pos = { x = 1, y = 1 },
    sound = { sound = 'meow_splat', per = 1.05, vol = 0.4 },
    calculate = function (self, card, context)
        if context.main_scoring and context.cardarea == G.hand then
            return {
                remove_default_message = true,
                xmult = 1.538920983,
                message = "X1.538920983",
                colour = G.ARGS.LOC_COLOURS.meow_goop,
                sound = "meow_splat",
                balance = SMODS.pseudorandom_probability(card, 'THEGOOPCONSUMES', 1, 4.2024769)
            }
        end

        if context.playing_card_end_of_round and context.cardarea == G.hand then
            -- spread
            if SMODS.pseudorandom_probability(card, 'THEGOOPCONSUMES', 1, 3) then
                local my_index = nil
                for i, v in ipairs(G.hand.cards) do
                    if v == card then
                        my_index = i
                        break
                    end
                end
                if my_index ~= nil then
                    local spread_cards = {}
                    if G.hand.cards[my_index+1] ~= nil and G.hand.cards[my_index+1].seal ~= "meow_goop" then table.insert(spread_cards, G.hand.cards[my_index+1]) end
                    if G.hand.cards[my_index-1] ~= nil and G.hand.cards[my_index-1].seal ~= "meow_goop" then table.insert(spread_cards, G.hand.cards[my_index-1]) end
                    if #spread_cards > 0 then
                        return {
                            message = "It spreads...",
                            colour = G.ARGS.LOC_COLOURS.meow_goop,
                            func = function ()
                                pseudorandom_element(spread_cards, "THEGOOPCONSUMES"):set_seal("meow_goop", nil, false)
                            end
                        }
                    end
                end
            end
        end
    end
}