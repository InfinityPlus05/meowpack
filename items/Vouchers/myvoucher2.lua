SMODS.Voucher {
    key = "myvoucher2",
    loc_txt = {
        name = "myvoucher2",
        text = {
            "orbs may appear",
            "in the shop"
        }
    },
    atlas = "Vouchers",
    pos = { x = 0, y = 1 },
    requires = {"v_meow_myvoucher1"},
    redeem = function (self, card)
        G.GAME.orb_rate = 1.5
    end
}