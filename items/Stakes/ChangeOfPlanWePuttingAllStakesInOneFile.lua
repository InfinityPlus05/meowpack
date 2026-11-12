if MeowCollab.config.stakes == false then return end

-- smots
SMODS.Stake {
    key = "smots",
    applied_stakes = {"stake_gold"},
    prefix_config = {
        above_stake = false,
        applied_stakes = false
    },
    loc_txt = {
        name = "Smots Stake",
        label = "Smots Stake",
        text = {
            "Shop can have {C:attention}Spiked{} Jokers",
            "{C:inactive,s:0.8}(Gives {X:dark_edition,C:white,s:0.8}X0.75{C:inactive,s:0.8} Mult)"
        },
        sticker = {
            name="Smots Sticker",
            text={
                "Used this Joker",
                "to win on {C:attention}Smots",
                "{C:attention}Stake{} difficulty",
            }
        }
    },
    atlas = "MeowCollabStakes",
    pos = { x = 1, y = 0 },
    sticker_atlas = "MeowCollabStickers",
    sticker_pos = { x = 0, y = 0 },
    colour = HEX("ffffcc"),
    above_stake = "stake_gold",
    modifiers = function ()
        G.GAME.starting_params.discards = G.GAME.starting_params.discards + 1
        G.GAME.modifiers.enable_meow_spike = true
    end
}

-- trans
SMODS.Stake {
    key = "meow",
    applied_stakes = {"stake_meow_smots"},
    prefix_config = {
        above_stake = false,
        applied_stakes = false
    },
    loc_txt = {
        name = "Trans Stake",
        text={
            "Cards in the",
            "shop cost {C:money}$1{} more",
            "{C:inactive,s:0.8}(the shopkeeper is transphobic)"
        },
        sticker = {
            name="Trans Sticker",
            text={
                "Used this Joker",
                "to win on {C:attention}Trans",
                "{C:attention}Stake{} difficulty",
            }
        }
    },
    atlas = "MeowCollabStakes",
    pos = { x = 0, y = 0 },
    sticker_atlas = "MeowCollabStickers",
    sticker_pos = { x = 0, y = 2 },
    colour = loc_colour("meow_trans", HEX("5BCEFA")),
    shiny = true,
    above_stake = "stake_meow_smots",
    modifiers = function ()
        -- G.GAME.inflation = G.GAME.inflation + 1
        G.GAME.modifiers.meow_trans_inflation = true
    end
}

-- lesbian
SMODS.Stake {
    key = "lesbian",
    applied_stakes = {"meow"},
    loc_txt = {
        name = "Lesbian Stake",
        text = {
            "Shop can have {C:attention}Yuri{} Jokers",
            "{C:inactive,s:0.8}(-1 Joker slot)"
        },
        sticker = {
            name="Lesbian Sticker",
            text={
                "Used this Joker",
                "to win on {C:attention}Lesbian",
                "{C:attention}Stake{} difficulty",
            }
        }
    },
    atlas = "MeowCollabStakes",
    pos = { x = 0, y = 1 },
    sticker_atlas = "MeowCollabStickers",
    sticker_pos = { x = 0, y = 1 },
    colour = HEX("a30262"),
    above_stake = "meow",
    modifiers = function ()
        G.GAME.modifiers.enable_meow_yuri = true
    end
}
