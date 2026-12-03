SMODS.Joker {
    key = 'hamstringer',
    atlas = 'legendary_league_items',
    pos = {
        x = 2,
        y = 12
    },
    soul_pos = {
        x = 3,
        y = 12
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            stacks = 0
        }
    },
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        local critdmg = crit_dmg()
        return {
            vars = {
                card.ability.extra.stacks,
                critdmg
            }
        }
    end,
    calculate = function(self, card, context)
        if context.tstmod_crit and not context.blueprint then
            card.ability.extra.stacks = card.ability.extra.stacks + 1
        end

        if context.individual and context.cardarea == G.hand and card.ability.extra.stacks > 0 and not context.end_of_round then
            return {
                mult = card.ability.extra.stacks * crit_dmg()
            }
        end

        if (context.end_of_round or context.setting_blind) and not context.blueprint then
            card.ability.extra.stacks = 0
        end
    end
}