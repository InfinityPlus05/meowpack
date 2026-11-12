SMODS.Joker {
    key = "myjoker1",
    loc_txt = {
        name = "myjoker1",
        text = {
            "{C:meow_orb}orbs{} can appear",
            "in arcana packs"
        }
    },
    rarity = 2,
    cost = 7,
    atlas = "MeowCollabNew",
    pos = { x = 3, y = 1 },
    blueprint_compat = false
}

SMODS.Booster:take_ownership_by_kind("Arcana", {
    create_card = function (self, card, i)
        local _card
        if next(SMODS.find_card("j_meow_myjoker1")) and pseudorandom("myjoker1") > 0.7 then
            _card = {set = "Orb", area = G.pack_cards, skip_materialize = true, soulable = true, key_append = "ar3"}
        elseif G.GAME.used_vouchers.v_omen_globe and pseudorandom('omen_globe') > 0.8 then
            _card = {set = "Spectral", area = G.pack_cards, skip_materialize = true, soulable = true, key_append = "ar2"}
        else
            _card = {set = "Tarot", area = G.pack_cards, skip_materialize = true, soulable = true, key_append = "ar1"}
        end
        return _card
    end
}, true)