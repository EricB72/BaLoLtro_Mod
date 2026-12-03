SMODS.Joker {
    key = 'demonic_embrace',
    atlas = 'legendary_league_items',
    pos = {
        x = 2,
        y = 4
    },
    soul_pos = {
        x = 3,
        y = 4
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            xchips = 1.45,
            xmult = 1.45,
            currentAugment = 1,
            augment = 4.5
        }
    },
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.xchips,
                card.ability.extra.xmult,
                card.ability.extra.currentAugment,
                card.ability.extra.augment
            }
        }
    end,
    calculate = function(self, card, context)
        if context.tstmod_plus_chips then
            card.ability.extra.currentAugment = math.min(card.ability.extra.augment / card.ability.extra.xchips, 1 + tstmod_current_score_percentage() / 100)

            return {
                xchips = card.ability.extra.xchips * card.ability.extra.currentAugment
            }
        end

        if context.tstmod_plus_mult then
            card.ability.extra.currentAugment = math.min(card.ability.extra.augment / card.ability.extra.xmult, 1 + tstmod_current_score_percentage() / 100)

            return {
                xmult = card.ability.extra.xmult * card.ability.extra.currentAugment
            }
        end
    end
}