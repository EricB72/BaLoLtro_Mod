local function bonus_per_money(dinero, paso, maximo)
    local k = math.floor(math.max(0, num(dinero)) / paso)
    local manos     = math.min(math.ceil(k / 2), maximo)
    local descartes = math.min(math.floor(k / 2), maximo)
    return manos, descartes
end

SMODS.Joker {
    key = 'eleisas_miracle',
    atlas = 'legendary_league_items',
    pos = {
        x = 2,
        y = 7
    },
    soul_pos = {
        x = 3,
        y = 7
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            paso = 50, 
            maximo = 5
        }
    },
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        local e = card.ability.extra
        local dinero = (G.GAME and G.GAME.dollars) or 0
        local h, d = bonus_per_money(dinero, e.paso, e.maximo)
        return { vars = { e.paso, e.maximo, h, d } }
    end,

    calculate = function(self, card, context)
        if context.setting_blind then
            local e = card.ability.extra
            local h, d = bonus_per_money(G.GAME.dollars, e.paso, e.maximo)
            if h > 0 or d > 0 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        if h > 0 then ease_hands_played(h) end
                        if d > 0 then ease_discard(d) end
                        return true
                    end
                }))
                return { message = '+' .. h .. ' Hands, +' .. d .. ' Discards', colour = G.C.BLUE }
            end
        end
    end,
}