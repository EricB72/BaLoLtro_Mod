SMODS.Joker {
    key = 'sword_of_the_divine',
    atlas = 'legendary_league_items',
    pos = {
        x = 0,
        y = 22
    },
    soul_pos = {
        x = 1,
        y = 22
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            percent = 50,
            last = 1
        }
    },
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        local e = card.ability.extra
        local max = 1
        if G.GAME then
            max = math.max(1, 1 + tstmod_crit_percent(card) / 100 * e.percent / 100)
        end
        return { vars = { e.percent, string.format('%.2f', max) } }
    end,

    crit_x = function(self, card)
        local e = card.ability.extra
        local max = math.max(1, 1 + tstmod_crit_percent(card) / 100 * e.percent / 100)
        local value = 1 + pseudorandom('tstmod_sword_of_the_divine') * (max - 1)
        e.last = value
        return value
    end,
    calculate = function(self, card, context)
        if context.tstmod_crit then
            SMODS.calculate_effect({
                message = 'x' .. string.format('%.2f', card.ability.extra.last),
                colour = HEX('9b1b30'),
            }, card)
        end
    end,
}