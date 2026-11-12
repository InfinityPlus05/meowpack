SMODS.Back {
    key = "Invisible",
    loc_txt = {
        name = "Invisible Deck",
        text = {
            "{C:blue}-2{} Hands, if there is space,",
            "{C:attention}Duplicate{} a random Joker",
            "when {C:attention}Boss Blind{} is defeated"
        },
        unlock={
            "Have at least {C:attention}10",
            "{C:attention}Joker{} cards in",
            "your Joker slots"
        },
    },
    atlas = "ThreeThree",
    pos = { x = 1, y = 1 },
    unlocked = false,
    apply = function(self, back)
        G.GAME.starting_params.hands = G.GAME.starting_params.hands - 2
    end,
    calculate = function (self, back, context)
        if context.round_eval and G.GAME.last_blind and G.GAME.last_blind.boss then
            local jokers = {}
            for i = 1, #G.jokers.cards do
                -- if G.jokers.cards[i] ~= card then
                    jokers[#jokers + 1] = G.jokers.cards[i]
                -- end
            end
            if #jokers > 0 then
                if #G.jokers.cards < G.jokers.config.card_limit then
                    G.E_MANAGER:add_event(Event({
                        func = function ()
                            local chosen_joker = pseudorandom_element(jokers, 'meow_invisible')
                            local copied_joker = copy_card(chosen_joker, nil, nil, nil,
                                chosen_joker.edition and chosen_joker.edition.negative)
                            copied_joker:add_to_deck()
                            G.jokers:emplace(copied_joker)
                            return true
                        end
                    }))
                    return { message = localize('k_duplicated_ex') }
                else
                    return { message = localize('k_no_room_ex') }
                end
            else
                return { message = localize('k_no_other_jokers') }
            end
        end
    end,
    check_for_unlock = function(self, args)
        return args.type == "modify_jokers" and G.jokers and #G.jokers.cards >= 10
    end
}