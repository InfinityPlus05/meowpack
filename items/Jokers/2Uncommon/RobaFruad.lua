SMODS.Joker {
    key = "robafraud",
    loc_txt = {
        name = "Ceroba Fraud",
        text = {
            "This Joker gives {C:white,X:mult}X2.5{} Mult if played",
	    " hand contains a {C:attention,T:t_justice}Glass Card{}",
            "{C:attention}Glass Cards {C:red,E:2}always{} break",
            "{C:inactive,E:1,s:0.8}\"ollie... i remember you're {X:spectral,C:white,E:1,s:0.8}divorces {C:inactive,E:1,s:0.8}</3\" -vee{}"
        }
    },
    config = { extra = {  } },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return { vars = {} }
    end,
    rarity = 2,
    cost = 7,
    atlas = "RobaFraud",
    pos = { x = 0, y = 0 },
    display_size = { w = 150, h = 95 },
    --pixel_size = { w = 150, h = 95 },
    blueprint_compat = true,
    calculate = function (self, card, context)
        if context.individual and context.cardarea == G.play and
            SMODS.has_enhancement(context.other_card, 'm_glass') then
                return {
                    xmult = 2.5
                }
        end

        -- destroy glass cards
        if context.destroy_card and context.cardarea == G.play and SMODS.has_enhancement(context.destroy_card, 'm_glass') then
            card.glass_trigger = true -- SMODS addition
            return { remove = true }
        end
    end,
    in_pool = function(self, args)
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_glass') then
                return true
            end
        end
        return false
    end
}