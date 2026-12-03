SMODS.Joker {
    key = 'chempunk_chainsword',
    atlas = 'league_items_good',
    pos = {
        x = 14,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            priceReducion = 4,
            maxPriceReducion = 40,
            currPrice = 0,
            activated = false
        }
    },
    rarity = 2,
    cost = 6,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.priceReducion,
                card.ability.extra.maxPriceReducion,
                card.ability.extra.currPrice,
                card.ability.extra.activated
            }
        }
    end,
    calculate = function(self, card, context)
        if (context.tstmod_plus_mult or context.tstmod_x_mult) and not context.blueprint then
            card.ability.extra.currPrice = (card.ability.extra.currPrice >= card.ability.extra.maxPriceReducion) and card.ability.extra.maxPriceReducion or (card.ability.extra.currPrice + card.ability.extra.priceReducion)
        end

        if context.starting_shop and not context.blueprint then
            card.ability.extra.activated = false
        end

        if (not card.ability.extra.activated and G.shop) or context.reroll_shop and not G.GAME.shop_free then
            if G.shop_jokers and G.shop_booster then
                for _, cards in pairs(G.shop_jokers.cards) do
                    cards.cost = cards.cost * (1 - card.ability.extra.currPrice / 100)
                end

                for _, booster in pairs(G.shop_booster.cards) do
                    booster.cost = booster.cost * (1 - card.ability.extra.currPrice / 100)
                end

                card.ability.extra.activated = true
                card.ability.extra.currPrice = 0
            end
        end
    end
}