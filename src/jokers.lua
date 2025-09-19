SMODS.Atlas
{
    key = "BALAKILL",
    path = "UltrakillJokers.png",
    px = 71,
    py = 95
}

--#region husk

--#region common/lesser

--filth - done!
SMODS.Joker {
    key = "filth",
    atlas = "BALAKILL",
    pos = { x = 1, y = 0 },
    rarity = 1,
    blueprint_compat = true,
    cost = 2,
    config = {
        extra = {
            chips = 30
        },
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips
            }
        }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips = card.ability.extra.chips
            }
        end
    end
}

--stray - done!
SMODS.Joker {
    key = "stray",
    atlas = "BALAKILL",
    pos = { x = 2, y = 0 },
    rarity = 1,
    blueprint_compat = true,
    cost = 4,
    config = {
        extra = {
            dollars = 4
        },
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.dollars
            }
        }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.cardarea == G.hand and context.individual and context.other_card:get_id() == 14 then
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + card.ability.extra.dollars
            return {
                dollars = card.ability.extra.dollars,
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.dollar_buffer = 0
                            return true
                        end
                    }))
                end
            }
        end
    end
}

--stalker - done!
SMODS.Joker {
    key = "stalker",
    atlas = "BALAKILL",
    pos = { x = 3, y = 0 },
    rarity = 1,
    blueprint_compat = false,
    eternal_compat = false,
    cost = 4,
    

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
    end,

    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            for _, scored_card in ipairs(context.scoring_hand) do
                scored_card:set_ability('m_stone', nil, true)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        scored_card:juice_up()
                        return true
                    end
                }))
            end

            SMODS.destroy_cards(card, nil, nil, true)
            return {
                message = "Stone!",
                colour = G.C.UI.TEXT_DARK
            }
        end
    end
}

--#endregion

--#region uncommon/greater

--schism - done!
SMODS.Joker {
    key = "schism",
    atlas = "BALAKILL",
    pos = { x = 4, y = 0 },
    rarity = 1,
    blueprint_compat = true,
    cost = 5,
    config = {
        extra = {
            mult = 1
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult
            }
        }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and not context.other_card:is_face() then

            context.other_card.ability.perma_mult = (context.other_card.ability.perma_mult or 0) + card.ability.extra.mult
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
    end
}

--#ednregion

--#endregion