SMODS.Voucher {
    key = "myvoucher1",
    loc_txt = {
        name = "myvoucher1",
        text = {
            "orbs that give {C:money}dolars{}",
            "have their values doubled"
        }
    },
    atlas = "Vouchers",
    pos = { x = 0, y = 0 },
    redeem = function (self, card)
        G.GAME.MeowCollab_OrbMultiplier = 2
    end
}