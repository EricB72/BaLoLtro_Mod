SMODS.Blind{
    key = 'thebot',
    name = "The Bot",
    boss = { min = 2 },                 -- earliest ante it can appear
    boss_colour = HEX('C79B3B'),
    mult = 2,
    dollars = 5,

    atlas = 'tstmod_blinds',            -- your animated blind atlas (see notes)
    pos = { x = 0, y = 0 },
    -- Decides whether a given card is debuffed by this blind
    recalc_debuff = function(self, card, from_blind)
        if card.area == G.jokers and not G.GAME.blind.disabled then
            for i, j in ipairs(G.jokers.cards) do
                if j == card then return i % 2 == 1 end
            end
        end
        return false
    end,

    recalc_debuff = function(self, card, from_blind)
        if card.area == G.jokers and not G.GAME.blind.disabled then
            for i, j in ipairs(G.jokers.cards) do
                if j == card then return i % 2 == 1 end
            end
        end
        return false
    end,

    -- Re-evaluate jokers when the blind starts, is disabled (Chicot) or defeated
    set_blind = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,
    disable = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,
    defeat = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,
}

--[[
SMODS.Blind{
    key = 'thesupp',
    name = "The Support",
    boss = { min = 2 },                 -- earliest ante it can appear
    boss_colour = HEX('C79B3B'),
    mult = 2,
    dollars = 5,

    atlas = 'tstmod_blinds',            -- your animated blind atlas (see notes)
    pos = { x = 0, y = 1 },
    -- Decides whether a given card is debuffed by this blind
    recalc_debuff = function(self, card, from_blind)
        if card.area == G.jokers and not G.GAME.blind.disabled then
            for i, j in ipairs(G.jokers.cards) do
                if j == card then return i % 2 == 1 end
            end
        end
        return false
    end,

    -- Re-evaluate jokers when the blind starts, is disabled (Chicot) or defeated
    set_blind = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,
    disable = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,
    defeat = function(self)
        for _, j in ipairs(G.jokers.cards) do SMODS.recalc_debuff(j) end
    end,]]