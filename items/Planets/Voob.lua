SMODS.Consumable {
    key = "voob",
    set = "Planet",
    loc_txt = {
        name="Voob",
        text={
            "{S:0.8}({S:0.8,V:1}lvl.#1#{S:0.8}){} Level up {C:attention}#2#",
            "{C:mult}+#3#{} Mult and {C:chips}+#4#{} chips"
        },
    },
    cost = 3,
    atlas = "MeowTarot",
    pos = { x = 0, y = 1 },
    config = { hand_type = 'meow_orange', softlock = true },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                G.GAME.hands[card.ability.hand_type].level,
                "orange",
                G.GAME.hands[card.ability.hand_type].l_mult,
                G.GAME.hands[card.ability.hand_type].l_chips,
                colours = { (G.GAME.hands[card.ability.hand_type].level == 1 and G.C.UI.TEXT_DARK or G.C.HAND_LEVELS[math.min(7, G.GAME.hands[card.ability.hand_type].level)]) }
            }
        }
    end,
    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge("i dont fucking know its an orange",
            G.C.FILTER, G.C.WHITE,
            1.2)
    end
}