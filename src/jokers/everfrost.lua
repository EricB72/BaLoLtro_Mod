SMODS.Joker {
    key = 'everfrost',
    atlas = 'legendary_league_items',
    pos = {
        x = 2,
        y = 8
    },
    soul_pos = {
        x = 3,
        y = 8
    },
    display_size = {
        w = 79,
        h = 78
    },
    config = {
        extra = {
            debuffs = 3,
            chips = 300,
        }
    },
    rarity = 4,
    cost = 11,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.debuffs,
                card.ability.extra.chips
            }
        }
    end,
    calculate = function(self, card, context)
        local e = card.ability.extra

        -- Entering a boss blind: disable it and grant its tag
        if context.setting_blind and not context.blueprint
           and context.blind and context.blind.boss and e.debuffs > 0 then

            e.debuffs = e.debuffs - 1

            -- Capture NOW (the event runs later)
            local slot = G.GAME.blind_on_deck
            local tag_key = G.GAME.round_resets.blind_tags
                            and G.GAME.round_resets.blind_tags[slot]

            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.blind:disable()
                    play_sound('timpani')
                    if tag_key then
                        add_tag(Tag(tag_key))
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                    end
                    return true
                end
            }))
            return { message = localize('ph_boss_disabled') }
        end

        -- Scoring: bonus chips against a disabled boss blind
        if context.joker_main and G.GAME.blind
           and G.GAME.blind.boss and G.GAME.blind.disabled then
            return { chips = e.chips }
        end
    end,
}