SMODS.Joker {
    key = 'black_cleaver',
    atlas = 'league_items_good',
    pos = {
        x = 9,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            percent = 5
            
        }
    },
    rarity = 2,
    cost = 6,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.percent
            }
        }
    end,
    calculate = function(self, card, context)
        if context.tstmod_plus_mult then
            local reduce = tstmod_reduce_max_blind(card.ability.extra.percent)

            if (reduce <= 0) then return end

            return {
                blindsize = -reduce
            }
        end
    end,--[[
    add_to_deck = function(self, card, context)
        card.ability.extra.originalBlind = G.GAME.blind.chips
    end,
    joker_display_def = function(JokerDisplay)
        ---@type JDJokerDefinition
        return {
            {
                ref_table = "card.joker_display_values",
                ref_value = "totalPercent"
            },
            {
                ref_table = "card.joker_display_values",
                ref_value = "score"
            },
            {
                ref_table = "card.joker_display_values",
                ref_value = "newScore"
            },
            text = {
                { ref_table = "card.joker_display_values", ref_value = "score" },
                { scale = 0.4 }
            },
            reminder_text = {
                { text = "(" },
                { ref_table = "card.joker_display_values", ref_value = "totalPercent" },
                { text = "% -> " },
                { ref_table = "card.joker_display_values", ref_value = "newScore" },
                { text = ")" }
            },
            calc_function = function(card)
                card.joker_display_values.score = 0
                card.joker_display_values.totalPercent = 0
                card.joker_display_values.newScore = 0
                
                --Calculate Mult cards and Steel cards ig (difficult to calculate each Mult trigger)

                if card.ability.extra.currentPercent >= card.ability.extra.maxPercent then
                    card.joker_display_values.totalPercent = card.ability.extra.currentPercent
                    card.joker_display_values.score = card.ability.extra.currDecrease
                    card.joker_display_values.newScore = G.GAME.blind.chips
                end
            end
        }
    end]]
}