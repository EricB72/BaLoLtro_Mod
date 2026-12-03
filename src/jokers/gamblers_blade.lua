SMODS.Joker {
    key = 'gamblers_blade',
    atlas = 'legendary_league_items',
    pos = {
        x = 0,
        y = 11
    },
    soul_pos = {
        x = 1,
        y = 11
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            guardado = 0,
            min = 1,
            max = 5,
            perdida = 25,
            chance = 12
        }
    },
    rarity = 4,
    cost = 11,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        local e = card.ability.extra
        local num, den = SMODS.get_probability_vars(card, 1, card.ability.extra.chance, 'tstmod_gamblers_blade')
        
        return { 
            vars = { 
                e.min, 
                e.max, 
                e.perdida, 
                e.guardado,
                num,
                den
        } }
    end,
    calculate = function(self, card, context)
        local e = card.ability.extra

        -- Another joker activated: store money
        if context.tstmod_joker_activado and context.joker ~= card then
            if SMODS.pseudorandom_probability(card, 'tstmod_gamblers_blade', 1, e.chance, 'tstmod_gamblers_blade') then
                local savedMoney = pseudorandom('tstmod_gamblers_blade', e.min, e.max)
                e.guardado = e.guardado + savedMoney
                return
                {
                    message = tostring(savedMoney) .. "$",
                    message_colour = G.C.gold
                }
            end
        end

        -- Skipping a blind: lose a % of the stored money
        if context.skip_blind and e.guardado > 0 then
            local perdido = math.ceil(e.guardado * e.perdida / 100)
            e.guardado = e.guardado - perdido
            return { message = '-$' .. perdido, colour = G.C.RED }
        end

        -- Boss blind defeated: pay everything and reset
        if context.end_of_round and not context.individual and not context.repetition
           and not context.game_over and G.GAME.blind and G.GAME.blind.boss
           and e.guardado > 0 then
            e.guardado = 0
        end
    end,
}