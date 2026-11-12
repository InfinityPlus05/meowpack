SMODS.Joker {
    key = "plutonium",
    loc_txt = {
        name = "Plutonium Rod",
        text = {
            "If {C:attention}High Card{} is not",
            "your highest level {C:attention}poker hand{},",
            "create a {C:dark_edition}Negative{} {C:planet}Pluto{}",
            "when entering the shop"
        }
    },
    config = { extra = {} },
    loc_vars = function (self, info_queue, card)
        return { vars = {} }
    end,
    rarity = 1,
    cost = 9,
    atlas = "MeowCollabNew",
    pos = { x = 2, y = 1 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.meow_cash_out then
            local _tally = 0
            for _, handname in ipairs(G.handlist) do
                if handname ~= 'High Card' then
                    if SMODS.is_poker_hand_visible(handname) and to_big(G.GAME.hands[handname].level) > to_big(_tally) then
                        _tally = G.GAME.hands[handname].level
                    end
                end
            end
            if _tally > G.GAME.hands["High Card"].level then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                G.E_MANAGER:add_event(Event({
                    trigger = 'before',
                    delay = 0.0,
                    func = function()
                        SMODS.add_card({
                            key = "c_pluto",
                            edition = "e_negative"
                        })
                        G.GAME.consumeable_buffer = 0
                        return true
                    end
                }))
                return { message = localize('k_plus_planet'), colour = G.C.SECONDARY_SET.Planet }
            end
        end
    end
}

local cash_out_ref = G.FUNCS.cash_out
G.FUNCS.cash_out = function (e)
    cash_out_ref(e)
    SMODS.calculate_context({
        meow_cash_out = true
    })
end