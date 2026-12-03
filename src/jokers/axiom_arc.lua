SMODS.Joker {
    key = 'axiom_arc',
    atlas = 'league_items_good',
    pos = {
        x = 5,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            currentNominator = 0,
            currentDenominator = 1,
            handsMax = 2
        }
    },
    rarity = 1,
    cost = 4,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.currentNominator,
                card.ability.extra.currentDenominator,
                card.ability.extra.handsMax
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and G.GAME.current_round.hands_played <= card.ability.extra.handsMax and not context.blueprint then
            card.ability.extra.currentNominator = 1
            card.ability.extra.currentDenominator = (G.GAME.current_round.discards_used + 1 or 1)
        elseif G.GAME.current_round.hands_played > card.ability.extra.handsMax and not context.blueprint then
            card.ability.extra.currentNominator = 0
            card.ability.extra.currentDenominator = 1
        end

        if context.mod_probability and not context.blueprint then
            return {
                numerator = context.numerator * (1 + (card.ability.extra.currentNominator / card.ability.extra.currentDenominator))
            }
        end
    end
}