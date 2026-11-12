SMODS.Back {
    key = "mydeck1",
    loc_txt = {
        name = "mydeck1",
        text = {
            "start with {C:meow_orb,T:v_meow_myvoucher1}myvoucher1{},",
            "{C:meow_orb,T:v_meow_myvoucher2}myvoucher2{} and",
            "a {C:meow_orb,T:c_meow_myorb7}myorb7{} card"
        }
    },
    -- loc_vars = function (self, info_queue, card)
    --     return {
    --         vars = {
    --             colours = {
    --                 HEX("5F806D")
    --             }
    --         }
    --     }
    -- end,
    atlas = "ThreeThree",
    pos = { x = 1, y = 0 },
    unlocked = false,
    apply = function(self, back)
        G.GAME.used_vouchers["v_meow_myvoucher1"] = true
        G.GAME.starting_voucher_count = (G.GAME.starting_voucher_count or 0) + 1
        G.E_MANAGER:add_event(Event({
            func = function()
                Card.apply_to_run(nil, G.P_CENTERS["v_meow_myvoucher1"])
                return true
            end
        }))

        G.GAME.used_vouchers["v_meow_myvoucher2"] = true
        G.GAME.starting_voucher_count = (G.GAME.starting_voucher_count or 0) + 1
        G.E_MANAGER:add_event(Event({
            func = function()
                Card.apply_to_run(nil, G.P_CENTERS["v_meow_myvoucher2"])
                return true
            end
        }))

        delay(0.4)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.add_card({ key = "c_meow_myorb7" })
                return true
            end
        }))
    end,
    check_for_unlock = function(self, args)
        return true
    end
}