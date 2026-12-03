SMODS.Joker {
    key = 'tf',
    atlas = 'league_items_good',
    pos = {
        x = 45,
        y = 1
    },
    display_size = {
        w = 68,
        h = 68
    },
    config = {
        extra = {
            dollars = 3.33,
            chipsMult = 3.33,
            multMult = 3.33,
            spellblade = true
        }
    },
    rarity = 3,
    cost = 9.99,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = {set = 'Other', key = 'm_spellblade' }
        return {
            vars = {
                card.ability.extra.dollars,
                card.ability.extra.chipsMult,
                card.ability.extra.multMult,
                card.ability.extra.spellblade
            }
        }
    end,
    calculate = function(self, card, context)
        if context.tstmod_spellblade then
            card.ability.extra.spellblade = true
        end

        --Spellblade
        if card.ability.extra.spellblade and context.individual and context.cardarea == G.play then
            if context.other_card:get_id() and context.other_card:get_id() == 3 then
                return {
                    xchips = card.ability.extra.chipsMult,
                    xmult = card.ability.extra.multMult,
                    dollars = card.ability.extra.dollars
                }
            end
        end

        if context.after and not context.blueprint then
            card.ability.extra.spellblade = false
        end
    end,
    set_badges = function(self, card, badges)
        badges[#badges+1] = create_badge(localize('b_spellblade'), G.C.ORANGE, G.C.WHITE, 1.2 )
    end
}

function num(x) if to_number then return to_number(x) end return x end

function tstmod_stat_total(campo, base)
    local total = base
    if G.jokers then
        for _, j in ipairs(G.jokers.cards) do
            local e = j.ability and j.ability.extra
            if not j.debuff and type(e) == 'table' and e[campo] ~= nil then
                total = total + num(e[campo])
            end
        end
    end
    return total
end

function tstmod_crit_percent(objeto, campo)
    campo = campo or 'crit_chance'
    local total = tstmod_stat_total(campo, 0)
    local id = (campo == 'crit_chance') and 'tstmod_crit'
    local num, den = SMODS.get_probability_vars(objeto, total, 100, id)
    return num / den * 100
end

function tstmod_ecrit_percent(objeto, campo)
    campo = campo or 'ecrit_chance'
    local total = tstmod_stat_total(campo, 0)
    local id = (campo == 'ecrit_chance') and 'tstmod_ecrit'
    local num, den = SMODS.get_probability_vars(objeto, total, 100, id)
    return num / den * 100
end

function tstmod_crit_x() --Multiply crit dmg
    local total = 1
    if G.jokers then
        for _, j in ipairs(G.jokers.cards) do
            local f = j.config.center.crit_x
            if f and not j.debuff then
                total = total * num(f(j.config.center, j))
            end
        end
    end
    return total
end

function tstmod_tirar(carta, campo, semilla)
    local prob = tstmod_stat_total(campo, 0)
    return prob > 0 and SMODS.pseudorandom_probability(carta, semilla, prob, 100, semilla)
end

function crit_dmg()
    return tstmod_stat_total('crit_mult', 175) / 100 * tstmod_crit_x()
end


local function efecto_mejora(carta, d)
    local centro = carta.config and carta.config.center
    if not centro or centro.set ~= 'Enhanced' then return nil end
    if centro.key == 'm_lucky' then return nil end   -- sus efectos son probabilísticos

    local a = carta.ability
    local function v(x) return num(x or 0) end
    local e = {}

    if v(a.bonus)    ~= 0 then e.chips  = v(a.bonus) * d end
    if v(a.mult)     ~= 0 then e.mult   = v(a.mult) * d end
    if v(a.x_mult)   >  1 then e.xmult  = v(a.x_mult) * d end
    if v(a.x_chips)  >  1 then e.xchips = v(a.x_chips) * d end
    if v(a.p_dollars) ~= 0 then e.dollars = math.floor(v(a.p_dollars) * d + 0.5) end

    return next(e) and e or nil
end

--Score Missing...
function score_missing()
    local b = G.GAME and G.GAME.blind

    if not (G.GAME.blind and G.GAME.blind.chips) then return 0 end
    if not (b and b.chips) or num(b.chips) <= 0 then return 0 end

    return math.max(0, num(G.GAME.blind.chips) - (num(G.GAME.chips)))
end

function percentage_score_missing()
    local b = G.GAME and G.GAME.blind

    if not (G.GAME.blind and G.GAME.blind.chips) then return 0 end
    if not (b and b.chips) or num(b.chips) <= 0 then return 0 end

    return math.max(0, ((num(G.GAME.blind.chips) - num(G.GAME.chips)) / num(G.GAME.blind.chips) * 100))
end

function percentage_score_done()
    local b = G.GAME and G.GAME.blind

    if not (G.GAME.blind and G.GAME.blind.chips) then return 0 end
    if not (b and b.chips) or num(b.chips) <= 0 then return 0 end

    return math.max(0, ((num(G.GAME.chips)) / num(G.GAME.blind.chips) * 100))
end

--Floor Decimal Formating
local function floorDecimal(num, decimals)
    local multi = 10 ^ (decimals or 0)
    return math.floor(num * multi) / multi
end

-- Da el % del score faltante, según los jokers con crit_missing
function crit_scores_missing(carta)
    local percentage = tstmod_stat_total('crit_missing', 0)
    if percentage <= 0 then return end
    local score = floorDecimal(score_missing() * crit_dmg() * percentage / 100, 2)
    if score > 0 then
        SMODS.calculate_effect({
            score = num(score)
        }, carta)
    end
end

--Gain Hand/Discard
local en_curso = false   -- evita bucles si un joker reacciona dando más manos

-- Ganar manos
local ease_hands_ref = ease_hands_played
function ease_hands_played(mod, instant)
    local ret = ease_hands_ref(mod, instant)
    if num(mod) > 0 and not en_curso then
        en_curso = true
        SMODS.calculate_context({ tstmod_hand_gained= true, cantidad = num(mod) })
        en_curso = false
    end
    return ret
end

-- Ganar descartes
local ease_discard_ref = ease_discard
function ease_discard(mod, instant, silent)
    local ret = ease_discard_ref(mod, instant, silent)
    if num(mod) > 0 and not en_curso then
        en_curso = true
        SMODS.calculate_context({ tstmod_discard_gained = true, cantidad = num(mod) })
        en_curso = false
    end
    return ret
end

local ease_dollars_ref = ease_dollars
function ease_dollars(mod, instant)
    if mod < 0 then
        for _, joker in ipairs(SMODS.find_card('j_tstmod_sword_of_blossoming_dawn')) do
            joker.ability.extra.currentAugment =
                num(joker.ability.extra.currentAugment or 0) + math.abs(num(mod))
        end
    end
    return ease_dollars_ref(mod, instant)
end

--Blind Total Percentage
local MAX_REDUCCION = 40

local function sync_round()
    if G.GAME.tstmod_round ~= G.GAME.round then
        G.GAME.tstmod_round = G.GAME.round
        G.GAME.tstmod_score_done = 0                       -- % done
        G.GAME.tstmod_reduced = 0                       -- % ya quitado
        G.GAME.tstmod_orig = num(G.GAME.blind.chips)     -- blind original de esta ronda
    end
end

function tstmod_current_score_percentage()
    sync_round()
    
    if G.GAME and G.GAME.blind and G.GAME.tstmod_round == G.GAME.round then
        return math.max(0, num(G.GAME.chips - G.GAME.blind.chips / 100)) or 0
    end
    return 0
end

function tstmod_current_reduction()
    if G.GAME and G.GAME.blind and G.GAME.tstmod_round == G.GAME.round then
        return G.GAME.tstmod_reduced or 0
    end
    return 0
end

function tstmod_missing_reduction()
    return MAX_REDUCCION - tstmod_current_reduction()
end

function tstmod_reduce_max_blind(pct)
    local b = G.GAME and G.GAME.blind
    if not (b and b.chips) or num(b.chips) <= 0 then return 0 end

    sync_round()
    local permitido = math.min(pct, tstmod_missing_reduction())
    if permitido <= 0 then return 0 end

    local quitar = floorDecimal((G.GAME.tstmod_orig * permitido / 100), 2)

    G.GAME.tstmod_reduced = G.GAME.tstmod_reduced + permitido
    return quitar
end

--Mult/Chips done...
local TIPOS = {
    chips   = { chips = true, h_chips = true, chip_mod = true },
    mult    = { mult = true, h_mult = true, mult_mod = true },
    x_chips = { x_chips = true, xchips = true, h_x_chips = true, Xchip_mod = true },
    x_mult  = { x_mult = true, xmult = true, Xmult = true, h_x_mult = true, Xmult_mod = true },
}
local CONTEXTO = {
    chips   = 'tstmod_plus_chips',
    mult    = 'tstmod_plus_mult',
    x_chips = 'tstmod_x_chips',
    x_mult  = 'tstmod_x_mult',
}

local calc_individual_ref = SMODS.calculate_individual_effect
local en_efecto = false   -- evita bucles si un joker responde con otro efecto

function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition)
    local ret = calc_individual_ref(effect, scored_card, key, amount, from_edition)

    if ret and not en_efecto and type(amount) ~= 'table' then
        for tipo, claves in pairs(TIPOS) do
            if claves[key] then
                en_efecto = true
                SMODS.calculate_context({
                    [CONTEXTO[tipo]] = true,
                    cantidad   = num(amount),    -- cuánto se suma o por cuánto se multiplica
                    fuente     = scored_card,    -- carta que da el efecto
                    clave      = key,            -- clave original ('mult', 'x_mult', ...)
                    de_edicion = from_edition,
                })
                en_efecto = false
                break
            end
        end
    end
    return ret
end

local calc_effect_ref = SMODS.calculate_effect
local en_activacion = false   -- avoids loops if something reacts with another effect

function SMODS.calculate_effect(effect, scored_card, ...)
    local r1, r2, r3 = calc_effect_ref(effect, scored_card, ...)

    local from_edition = select(1, ...)
    if not en_activacion and not from_edition
       and scored_card and scored_card.ability and scored_card.ability.set == 'Joker'
       and type(effect) == 'table' and next(effect) then
        en_activacion = true
        SMODS.calculate_context({ tstmod_joker_activado = true, joker = scored_card })
        en_activacion = false
    end
    return r1, r2, r3
end

SMODS.current_mod.calculate = function(self, context)
    --Spellblade
    if context.before then
        local actual = context.scoring_name
        local previa = G.GAME.tstmod_last_hand

        if previa and previa ~= 'High Card' and actual == 'High Card' then
            SMODS.calculate_context({
                tstmod_spellblade = true,
                last_hand = previa,
            })
        end

        G.GAME.tstmod_last_hand = actual
    end

    --Crit
    if context.individual and context.cardarea == G.play then
    local carta = context.other_card
    if carta and not carta.debuff then
        local d = crit_dmg()

        -- Crítico normal: Mult = chips de la carta × daño
        if tstmod_tirar(carta, 'crit_chance', 'tstmod_crit') then
            local mult = carta:get_chip_bonus() * d
            if mult > 0 then
                SMODS.calculate_effect(
                    { mult = mult, message = localize('b_crit'), colour = G.C.MULT }, carta)
            end
            crit_scores_missing(carta)
            SMODS.calculate_context({ tstmod_crit = true, carta = carta })
        end

        -- Crítico mejorado: lo que da la mejora, del mismo tipo, × daño
        if tstmod_tirar(carta, 'ecrit_chance', 'tstmod_ecrit') then
            local ef = efecto_mejora(carta, d)
            if ef then
                ef.message = localize('b_crit')
                SMODS.calculate_effect(ef, carta)

            end
            SMODS.calculate_context({ tstmod_ecrit = true, carta = carta })
        end
    end
end

end