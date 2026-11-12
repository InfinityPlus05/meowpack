SMODS.Joker {
    key = "scarab",
    loc_txt = {
        name = "Go My Scarab",
        text = {
            "This Joker gains",
            "{X:mult,C:white} X#1# {} Mult every time",
            "a {C:tarot}Tarot{} card is used",
            "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
            "{C:inactive,s:0.6}Go my ___ jokes counter: #3#"
        }
    },
    config = { extra = { Xmult = 1, Xmult_mod = 0.05 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult_mod, card.ability.extra.Xmult, MeowCollab.config.scarab_jokes or 0 } }
    end,
    rarity = 2,
    cost = 7,
    atlas = "MeowCollab",
    pos = { x = 4, y = 1 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.using_consumeable and not context.blueprint and context.consumeable.ability.set == 'Tarot' then
            card.ability.extra.Xmult = card.ability.extra.Xmult + card.ability.extra.Xmult_mod
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.Xmult } }
            }
        end
        if context.joker_main then
            return {
                Xmult = card.ability.extra.Xmult
            }
        end
    end,
    add_to_deck = function (self, card, from_debuff)
        if not from_debuff then
            MeowCollab.config.scarab_jokes = (MeowCollab.config.scarab_jokes or 0) + 1
            SMODS.save_mod_config(MeowCollab)
        end
    end
}