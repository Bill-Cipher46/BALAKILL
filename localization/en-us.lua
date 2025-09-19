return {
    descriptions = {
        Joker = {
            --#region husk

            --#region common/lesser
            j_bk_filth = {
                name = "Filth",
                text = {
                    "{C:chips}+#1#{} Chips"
                }
            },

            j_bk_stray = {
                name = "Stray",
                text = {
                    "At end of round, earn",
                    "{C:money}$#1#{} for all {C:attention}Aces{}",
                    "held in hand"
                }
            },

            j_bk_stalker = {
                name = "Stalker",
                text = {
                    "Convert all played and",
                    "scoring cards into {C:attention}Stone",
                    "cards, then destroy this card"
                }
            },
            --#endregion

            --#region greater/uncommon

            j_bk_schism = {
                name = "Schism",
                text = {
                    "All played {C:attention}non-face{}",
                    "cards permanently gain",
                    "{C:mult}+#1#{} Mult when scored"
                }
            }

            --#endregion

            --#endregion
        }
    }
}