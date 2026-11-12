SMODS.Joker {
    key = "tutorial",
    loc_txt = {
        name = "Tutorial",
        text = {
            "Earn {C:money}$2{} per {C:attention}hand played{}",
            "at end of round",
        }
    },
    config = { extra = {} },
    loc_vars = function (self, info_queue, card)
        return { vars = {} }
    end,
    rarity = 1,
    cost = 5,
    atlas = "MeowCollabNew",
    pos = { x = 4, y = 1 },
    blueprint_compat = false,
    calc_dollar_bonus = function(self, card)
        return G.GAME.current_round.hands_played * 2 or nil
    end
}

-- local file = assert(NFS.newFile("C:\\Users\\Admin\\AppData\\Roaming\\Balatro\\Mods\\MeowCollab\\tutorial.ogv"))
-- local video_stream = love.video.newVideoStream(file)
-- local tutorial_vid = love.graphics.newVideo(video_stream)
-- tutorial_vid:play()

-- local draw_old = love.draw
-- love.draw = function ()
--     draw_old()
--     love.graphics.draw(tutorial_vid, 0, 0)
-- end