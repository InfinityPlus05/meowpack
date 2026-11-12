if next(SMODS.find_mod("Fluidity"))~=nil then return end

SMODS.Joker {
    key = "goop_hornet",
    loc_txt = {
        name = "Goop Hornet",
        text = {
            "When the first hand",
            "of a round is played,",
            "{C:meow_goop,E:2}goop a random card in hand",
        }
    },
    config = { extra = {} },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS["meow_goop"]
        return { vars = {} }
    end,
    rarity = 2,
    cost = 7,
    atlas = "MeowCollabNew",
    pos = { x = 9, y = 0 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.first_hand_drawn and not context.blueprint then
            local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
        end
        if context.before and G.GAME.current_round.hands_played == 0 then
            local cards = {}
            for _, v in ipairs(G.hand.cards) do
                if v.seal ~= "meow_goop" then
                    table.insert(cards, v)
                end
            end
            if #cards > 0 then
                return {
                    message = "Gooped",
                    colour = G.ARGS.LOC_COLOURS.meow_goop,
                    func = function ()
                        pseudorandom_element(cards, "THEGOOPCONSUMES"):set_seal("meow_goop", nil, false)
                    end
                }
            end
        end
    end
}