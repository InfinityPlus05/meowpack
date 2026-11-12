SMODS.PokerHand {
    key = "orange",
    loc_txt = {
        name = "orange",
        description = {
            "4 or more stone cards. They may",
            "be played with 1 other unscored card",
        }
    },
    visible = false,
    chips = 110, mult = 11,
    l_chips = 45, l_mult = 3,
    example = {
        { 'C_A', true, enhancement = 'm_stone' },
        { 'C_8', false },
        { 'C_A', true, enhancement = 'm_stone' },
        { 'C_A', true, enhancement = 'm_stone' },
        { 'C_A', true, enhancement = 'm_stone' }
    },
    evaluate = function (parts, hand)
        local rocks = {}
        for _, v in ipairs(hand) do
            if SMODS.has_enhancement(v, "m_stone") then
                table.insert(rocks, v)
            end
        end
        if #rocks >= 4 then return rocks else return {} end
    end
}