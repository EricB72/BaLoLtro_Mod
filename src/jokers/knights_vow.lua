local function choose_rare_or_leg(legendario)
    local pool = G.P_JOKER_RARITY_POOLS[legendario and 4 or 3] or {}
    local possibles = {}
    for _, c in ipairs(pool) do
        if c.unlocked ~= false and not next(SMODS.find_card(c.key)) then
            possibles[#possibles + 1] = c
        end
    end
    if #possibles == 0 then return nil end
    return pseudorandom_element(possibles, pseudoseed('tstmod_knights_vow'))
end

SMODS.Joker {
    key = 'knights_vow',
    atlas = 'league_items_good',
    pos = {
        x = 48,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            odds = 50,
            neg = 100
        }
    },
    rarity = 3,
    cost = 10,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        local num, den = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'tstmod_knights_vow')
        local num1, den1 = SMODS.get_probability_vars(card, 1, card.ability.extra.neg, 'tstmod_knights_vow')
        return { vars = { num, den, den1 } }
    end,
    calculate  = function(self, card, context)
        if context.selling_card and not context.blueprint then
            local sold = context.card
            if not sold or sold == card or sold.ability.set ~= 'Joker' then return end

            -- Posiciones actuales (la sold aún está en el área en este momento)
            local idx_mio, idx_sold
            for i, j in ipairs(G.jokers.cards) do
                if j == card then idx_mio = i end
                if j == sold then idx_sold = i end
            end
            if not (idx_mio and idx_sold) or idx_sold ~= idx_mio - 1 then return end

            local right = G.jokers.cards[idx_mio + 1]
            if not right then return end

            -- Decidir ahora (no dentro del evento)
            local legendario = SMODS.pseudorandom_probability(
                card, 'tstmod_knights_vow', 1, card.ability.extra.odds, 'tstmod_knights_vow')
            local centro = choose_rare_or_leg(legendario) or choose_rare_or_leg(false)
            local negativo = SMODS.pseudorandom_probability(
                card, 'tstmod_neg', 1, card.ability.extra.neg, 'tstmod_neg')
            local centro = choose_rare_or_leg(legendario) or choose_rare_or_leg(false)
            if not centro then return end

            G.E_MANAGER:add_event(Event({
                trigger = 'after', delay = 0.3,
                func = function()
                    right:juice_up(0.6, 0.6)
                    play_sound('tarot1')
                    right:set_ability(centro)
                    if negativo then
                        right:set_edition('e_negative', true)   -- sustituye su edición actual
                    end
                    right:start_materialize({ G.C.WHITE, negativo and G.C.DARK_EDITION or G.C.GOLD })
                    return true
                end
            }))
            return { message = negativo and '¡Negativo!' or (legendario and '¡Legendario!' or '¡Alquimia!') }
        end
    end
}