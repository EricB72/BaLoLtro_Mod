local function higher_level_hand(nombre)
    local jugada = G.GAME.hands[nombre]
    if not jugada then return false end
    local maximo = 0
    for _, h in pairs(G.GAME.hands) do
        if h.visible then maximo = math.max(maximo, num(h.level)) end
    end
    return num(jugada.level) >= maximo
end

SMODS.Joker {
    key = 'fiendhunter_bolts',
    atlas = 'league_items_good',
    pos = {
        x = 28,
        y = 0
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            xmultGain = 0.15,
            current = 1
 }
    },
    rarity = 2,
    cost = 5,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = {set = 'Other', key = 'm_crit' }

        return {
            vars = {
                card.ability.extra.xmultGain, 
                card.ability.extra.current
            }
        }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            if higher_level_hand(context.scoring_name) then
                card.ability.extra.current = card.ability.extra.current + card.ability.extra.xmultGain
                
                return { 
                    message = '+X' .. string.format('%.2f', card.ability.extra.xmultGain), colour = G.C.MULT 
                }
            elseif card.ability.extra.current > 1 then
                card.ability.extra.current = 1
                
                return { 
                    message = 'Reset', colour = G.C.RED 
                }
            end
        end

        -- Aplicar el Xmult (con posible crítico)
        if context.joker_main and card.ability.extra.current > 1 then
            local value = card.ability.extra.current
            
            if tstmod_tirar(card, 'crit_chance', 'tstmod_crit') then
                value = value * crit_dmg()
                SMODS.calculate_effect({ message = localize("b_crit"), colour = G.C.MULT }, card)
            end
            
            return { 
                xmult = value
            }
        end
    end
}

