SMODS.Joker {
    key = 'galeforce',
    atlas = 'legendary_league_items',
    pos = {
        x = 0,
        y = 10
    },
    soul_pos = {
        x = 1,
        y = 10
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            mult = 100,
            max_x = 1.5,
            activo = false;
        }
    },
    eternal_compat = false,
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        local e = card.ability.extra
        return { vars = 
        { 
            e.mult, 
            e.max_x, 
            string.format('%g', e.mult * (1 + (e.max_x - 1) * (percentage_score_done() or 0) / 100)) 
        } 
    }
    end,
    calculate = function(self, card, context)
        local e = card.ability.extra

        -- Skipping a blind: become Perishable and activate
        if context.skip_blind and not context.blueprint then
            e.activo = true
            if card.add_sticker then
                card:add_sticker('perishable', true)
            else
                card:set_perishable(true)
            end
            return { message = 'Perishable!', colour = G.C.RED }
        end

        -- Each hand: Mult scaled by the score already done
        if context.joker_main and e.activo then
            return { mult = e.mult * (1 + (e.max_x - 1) * (percentage_score_done() or 0) / 100) }
        end
    end,
}