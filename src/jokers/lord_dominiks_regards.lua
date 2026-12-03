SMODS.Joker {
    key = 'lord_dominiks_regards',
    atlas = 'league_items_good',
    pos = {
        x = 53,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            crit_missing = 2.5
        }
    },
    rarity = 2,
    cost = 5,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = {set = 'Other', key = 'm_crit' }

        return { vars = { 
            card.ability.extra.crit_missing
        } 
    }
    end
}