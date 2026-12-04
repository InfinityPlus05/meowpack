SMODS.ConsumableType {
    key = "Orb",
    default = "c_meow_myorb1",
    collection_rows = {5, 5, 5},
    primary_colour = HEX("5F806D"),
    secondary_colour = HEX("5F806D"),
    loc_txt = {
        name = 'Orb', -- used on card type badges
        collection = 'My Orbs', -- label for the button to access the collection
        undiscovered = { -- description for undiscovered cards in the collection
            name = 'Undiscovered Orb',
            text = { 'Streamer go orb' },
        },
    }
}

SMODS.UndiscoveredSprite {
    key = "Orb",
    atlas = "Orbs",
    pos = { x = 1, y = 3 },
    overlay_pos = { x = 2, y = 3 },
    display_size = { w = 71, h = 71 },
}




-- test orb
--[[
SMODS.Consumable {
    key = "myorb1",
    set = "Orb",
    loc_txt = {
        name = "myorb1",
        text = {
            "wow test meow"
        }
    },
    atlas = "Orbs",
    pos = { x = 0, y = 0 },
    display_size = { w = 71, h = 71 },
}
]]