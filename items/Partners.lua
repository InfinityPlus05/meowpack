if next(SMODS.find_mod("partner"))==nil then return end

Partner_API.Partner {
    key = "vee",
    loc_txt = {
        name = "Veemowo",
        text = {
            "{X:meow_emult,C:white}^1.0247{} Mult"
        },
        unlock={
            "Win a run with",
            "{C:attention}Veemowo{} on",
            "{C:attention}Gold Stake{} difficulty",
        }
    },
    config = { extra = {} },
    individual_quips = true,
    unlocked = false,
    discovered = true,
    pos = {x = 0, y = 0},
    atlas = "Partners",
    calculate = function (self, card, context)
        if context.joker_main then
            local meowtable = { "meow!", "mrrrp!", "mrraa!", "purrr!", "mrrrow!", "mrrraow!" }
            local var = math.random(3)
            local meowsound = ""
            if var == 1 then
                meowsound = "meow_vee_meow1"
            end
            if var == 2 then
                meowsound = "meow_vee_meow2"
            end
            if var == 3 then
                meowsound = "meow_vee_meow3"
            end
            return {
                remove_default_message = true,
                mult = math.floor((mult ^ 1.0247) - mult),
                message = meowtable[math.random(#meowtable)],
                colour = HEX("E05CF7"),
                sound = meowsound
            }
        end
    end,
    check_for_unlock = function(self, args)
        for _, v in pairs(G.P_CENTER_POOLS["Joker"]) do
            if v.key == "j_meow_vee" then
                if get_joker_win_sticker(v, true) >= 8 then
                    return true
                end
                break
            end
        end
    end
}