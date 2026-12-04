return {
    descriptions = {
        Enhanced = {
            m_meow_sat = {
                name = "Sympathetic Card",
                text = {
                    "Gives {C:mult}+#1#{} Mult for every",
                    "unique suit in played hand",
                }
            },
            m_meow_storyteller = {
                name = "Empathetic Card",
                text = {
                    "Gives {C:chips}+#1#{} Chips for every",
                    "unique suit in played hand",
                }
            },
            m_meow_dawn = {
                name = "Antipathetic Card",
                text = {
                    "Gives {X:chips,C:white}X#1#{} Chips when",
                    "scored if played hand",
                    "contains no {C:meow_light_suit}light suits{}",
                    "{C:red,E:2}Self-destructs{} if held in hand",
                    "when hand is played",
                }
            },
            m_meow_tsuki = {
                name = "Apathetic Card",
                text = {
                    "Gives {X:mult,C:white}X#1#{} Mult when",
                    "scored if played hand",
                    "contains no {C:meow_dark_suit}dark suits{}",
                    "{C:red,E:2}Self-destructs{} if held in hand",
                    "when hand is played",
                }
            },
        },
        Other = {
            meow_perishable = {
                name = "Perishable",
                text = {
                    "Debuffed after",
                    "{C:attention}#1#{} rounds",
                },
            },
            meow_light_suits = {
                name = "Light Suits",
                text = {
                    "{C:diamonds}Diamonds{}, {C:hearts}Hearts{}"
                }
            },
            meow_dark_suits = {
                name = "Dark Suits",
                text = {
                    "{C:spades}Spades{}, {C:clubs}Clubs{}"
                }
            },
        },
    },
    misc = {
        quips = {
            pnr_meow_vee_1 = {
                "mrreow :3"
            }
        },
        dictionary = {
			meow_polychrome = "Polychrome!",
			meow_switch = "Switch!",
			meow_none = "None",
			meow_saved_by_loop = "Looped and lost hand size",
            meow_destroyed_ex = "Destroyed!",
		},
        v_dictionary = {
            meow_hands_minus = "-#1# Hands",
            meow_a_discards = "+#1# Discards",
        }
    }
}