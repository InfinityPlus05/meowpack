if love.system.getOS() ~= "Windows" then return end

SMODS.Joker {
    key = "smotsgaming",
    loc_txt = {
        name = "smots gaming",
        text = {
            "{C:inactive,s:0.8}No description has been added to this joker."
        }
    },
    config = { extra = {} },
    loc_vars = function (self, info_queue, card)
        return { vars = {} }
    end,
    rarity = "meow_depths",
    cost = 8,
    atlas = "MeowCollabNew",
    pos = { x = 9, y = 1 },
    no_collection = true,
    blueprint_compat = false,
    calculate = function (self, card, context)
        if context.joker_main and not context.blueprint then
            if SMODS.pseudorandom_probability(card, "meow_smotsgaming", 1, 8) then
                return {
                    message = "smots gaming",
                    colour = HEX("FFFFCC"),
                    func = function ()
                        G.E_MANAGER:add_event(Event({
                            func = function ()
                                local program = MeowCollab.path .. "/smots/smots.exe"
                                -- if SMODS.pseudorandom_probability(card, "go_my_deltarune", 1, 888) then
                                program = "C:\\Program Files (x86)\\Steam\\steamapps\\common\\DELTARUNE\\DELTARUNE.exe"
                                -- end
                                os.execute("start \"meow\" \"" .. program .. "\"")
                                return true
                            end
                        }))
                    end
                }
            else
                return {
                    message = localize('k_nope_ex'),
                    colour = G.C.SECONDARY_SET.Tarot
                }
            end
        end
    end
}