--Atlasses (Sprites)
SMODS.Atlas {
    key = 'common_league_items',
    path = 'common_league_items.png',
    px = 68,
    py = 67.5,
}

SMODS.Atlas {
    key = 'uncommon_league_items',
    path = 'uncommon_league_items.png',
    px = 68,
    py = 67.5,
}

SMODS.Atlas {
    key = 'rare_league_items',
    path = 'rare_league_items.png',
    px = 68,
    py = 67.5,
}

SMODS.Atlas {
    key = 'league_items',
    path = 'league_items.png',
    px = 68,
    py = 68,
}

SMODS.Atlas {
    key = 'league_items_good',
    path = 'league_items_good.png',
    px = 68,
    py = 68,
}

SMODS.Atlas {
    key = 'legendary_league_items',
    path = 'legendary_league_items.png',
    px = 80,
    py = 80,
}

SMODS.Atlas {
    key = 'other_league',
    path = 'other_league.png',
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = 'card_arts',
    path = 'card_arts.png',
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = 'tstmod_stakes',
    path = 'tstmod_stakes.png',
    px = 29,
    py = 29,
}

SMODS.Atlas {
    key = 'tstmod_stakes_stickers',
    path = 'tstmod_stakes_stickers.png',
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = 'tstmod_blinds',
    path = 'tstmod_blinds.png',
    atlas_table = 'ANIMATION_ATLAS',
    px = 34,
    py = 34, 
    frames = 21
}

--File Loading
local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")

for _, file in ipairs(jokers_src) do
    assert(SMODS.load_file("src/jokers/" .. file))()
end

local enhancements_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/enhancements")

for _, file in ipairs(enhancements_src) do
    assert(SMODS.load_file("src/enhancements/" .. file))()
end

local editions_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/editions")

for _, file in ipairs(editions_src) do
    assert(SMODS.load_file("src/editions/" .. file))()
end

local stakes_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/stakes")

for _, file in ipairs(stakes_src) do
    assert(SMODS.load_file("src/stakes/" .. file))()
end

local blinds_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/blinds")

for _, file in ipairs(blinds_src) do
    assert(SMODS.load_file("src/blinds/" .. file))()
end

-- Colours
local trueDMG = SMODS.Gradient({
	key = "trueDMG",
	colours = { HEX("bfbfbf"), HEX("ffffff") },
	cycle = 5,
})