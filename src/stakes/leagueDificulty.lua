SMODS.Stake{
    key = 'leagueStake1',
    name = 'League Stake',
    colour = HEX('FF003668'),

    applied_stakes = { 'black' },        -- hereda las dificultades anteriores
	prefix_config = { applied_stakes = { mod = false } },

    atlas = 'tstmod_stakes',            -- tu atlas con la ficha de la dificultad
    pos = { x = 0, y = 0 },
    sticker_atlas = 'tstmod_stakes_stickers',
    sticker_pos = { x = 0, y = 0 },

    modifiers = function()
        G.GAME.modifiers.tstmod_everything_boss_after = true
        G.GAME.tstmod_ante_jefes = 1
    end,
}

local function aplicar_todo_boss()
    if not (G.GAME and G.GAME.modifiers and G.GAME.modifiers.tstmod_everything_boss_after) then return end
    local ante = (G.GAME.round_resets.ante or 1)
    if num(G.GAME.tstmod_ante_jefes) == ante then return end   -- ya hecho en este ante

    G.GAME.round_resets.blind_choices.Small = get_new_boss()
    G.GAME.round_resets.blind_choices.Big   = get_new_boss()
    G.GAME.tstmod_ante_jefes = ante
end

-- Cada vez que se reinician las blinds al cambiar de ante
local reset_blinds_ref = reset_blinds
function reset_blinds()
    reset_blinds_ref()
    aplicar_todo_boss()
end

-- Al empezar o cargar una partida
local start_run_ref = Game.start_run
function Game:start_run(args)
    start_run_ref(self, args)
    aplicar_todo_boss()
end