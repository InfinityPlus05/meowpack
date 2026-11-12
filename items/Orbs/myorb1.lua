SMODS.Consumable {
    key = "myorb1",
    set = "Orb",
    loc_txt = {
        name = "myorb1",
        text = {
            "give #3# the",
            "sell value of your",
            "current consumeables",
            "{C:inactive}(max of {C:money}#1# dolar{C:inactive})",
            "{C:inactive}(currently {C:money}#2# dolar{C:inactive})"
        }
    },
    config = { extra = { max = 30, money = 0 } },
    loc_vars = function(self, info_queue, card)
        local money = 0
        if G.consumeables then
            for i = 1, #G.consumeables.cards do
                if G.consumeables.cards[i] ~= card then
                    money = money + G.consumeables.cards[i].sell_cost
                end
            end
        end
        money = money * 2
        card.ability.extra.money = math.min(money, card.ability.extra.max)

        local text = "double"
        if G.GAME.MeowCollab_OrbMultiplier == 2 then
            text = "quadruple"
        end

        return { vars = { card.ability.extra.max * (G.GAME.MeowCollab_OrbMultiplier or 1), card.ability.extra.money * (G.GAME.MeowCollab_OrbMultiplier or 1), text } }
    end,
    atlas = "Orbs",
    pos = { x = 0, y = 0 },
    display_size = { w = 71, h = 71 },
    use = function (self, card, area, copier)
        local money = 0
        if G.consumeables then
            for i = 1, #G.consumeables.cards do
                if G.consumeables.cards[i] ~= card then
                    money = money + G.consumeables.cards[i].sell_cost
                end
            end
        end
        money = money * 2
        card.ability.extra.money = math.min(money, card.ability.extra.max)

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                card:juice_up(0.3, 0.5)
                ease_dollars(card.ability.extra.money * (G.GAME.MeowCollab_OrbMultiplier or 1), true)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        local money = 0
        if G.consumeables then
            for i = 1, #G.consumeables.cards do
                if G.consumeables.cards[i] ~= card then
                    money = money + G.consumeables.cards[i].sell_cost
                end
            end
        end
        money = money * 2
        card.ability.extra.money = math.min(money, card.ability.extra.max)

        return card.ability.extra.money > 0
    end
}