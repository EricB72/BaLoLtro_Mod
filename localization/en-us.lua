return {
    descriptions = {
        Joker = {
            j_tstmod_sg = {
                name = 'Sterak\'s Gage',
                text = {
                    {
                    '{C:attention}#3#%{} of base',
                    '{C:chips}Chips{} and {C:mult}Mult{}.'
                },
                {
                    'If remaining {C:chips}Hands{} are equal to {C:attention}#4#{}',
                    'Gives {C:chips}#5#{} Hand/s.',
                    '{C:inactive}(Has a #7# round cooldown){}',
                    '{C:inactive}(Rounds unused: #6#)'
                }
                }
            },
            j_tstmod_tf = {
                name = 'Trinity Force',
                text = {
                        'Spellblade: 3s scored give {C:money}$#1#{}, {X:chips,C:white}X#2#{} Chips',
                        'and {X:mult,C:white}X#3#{} Mult.',
                        '{C:inactive}(Last Hand: #5#)'
                    }
            },
            j_tstmod_dad = {
                name = 'Dusk and Dawn',
                text = {
                    'Spellblade: Rettriggers hand per',
                    'each scoring card.'
                }
            },
            j_tstmod_blc = {
                name = 'Bloodletter\'s Curse',
                text = {
                    'For each scored card with a',
                    'different rank on an entire round,',
                    'decrease total score',
                    'required by {X:purple,C:white}#3#%{} up to {X:purple,C:white}#1#%{}.',
                    '{C:inactive}(Current: #2#% -> #4#){}'
                }
            },
            j_tstmod_ymgb = {
                name = 'Youmuu\'s Ghostblade',
                text = {
                    '{C:attention}+#1#{} hand size',
                    'Selling this during a blind,',
                    'gives {C:attention}#2#{} temporal hand size instead.'
                }
            },
            j_tstmod_bork = {
                name = 'Blade of the Ruined King',
                text = {
                    'Gives {X:purple,C:white}#1#%{} of the missing score',
                    'for every {C:attention}King{} scored.'
                }
            },
            j_tstmod_rdc = {
                name = 'Rabadon\'s Deathcap',
                text = {
                    'Gives {X:chips,C:white}X#2#{} Chips and {X:mult,C:white}X#2#{} Mult{}.',
                    'when not playing a {C:attention}#1#{}.'
                }
            },
            j_tstmod_sf = {
                name = 'Shadowflame',
                text = {
                {
                    '{C:mult}Critical Strikes{} caused by',
                    'this Joker affects Enhancements.' 
                },
                    {'If score left is lower than {C:green}#2#%{}.',
                    'Guarantees a {C:mult}Critical Strike',
                    '{C:inactive}(Crit DMG: #6#%)'}
                }
            },
            j_tstmod_hr = {
                name = 'Hollow Radiance',
                text = {
                    {
                        'Gives {C:chips}+#1#{} Chips.'
                    },
                    {
                        'If the first hand played scores',
                        '{C:green}#3#%{} or more of required score,',
                        'gives {X:purple,C:white}#2#%{} of required score as {C:chips}Chips{} instead.'
                    }
                }
            },
            j_tstmod_am = {
                name = 'Abyssal Mask',
                text = {
                    {'Every hand after the',
                    'first one gives {X:chips,C:white}X#1#{}.'
                }
                }
            },
            j_tstmod_act = {
                name = 'Actualizer',
                text = {
                    {
                        '{C:chips}#1#{} Hand'
                    },
                    {
                        'Sell this card to enhance',
                        'every card in you hand,',
                        'selected cards will also',
                        'be granted a seal.'
                    }
                }
            },
            j_tstmod_acs = {
                name = 'Archangel\'s Staff',
                text = {
                    {
                        'Gives {C:chips}+#9#{} Chips, equal to {C:attention}#1#{} times the total',
                        'number of enhanced cards in deck.'
                    },
                    {
                        'Every {C:attention}#2#{} cards scored, enhances',
                        'the {C:attention}#9#{} left-most cards in hand.',
                        '{C:inactive}(Cards scored: #5#)',
                        '{C:inactive}(Next enh.: #10#)'
                    },
                    {
                        'Transforms into {C:chips}Seraph\'s Embrace{}',
                        'after {C:attention}#3#{} triggers.',
                        '{C:inactive}(Triggers: #6#)'
                    }
                }
            },
            j_tstmod_sebr = {
                name = 'Seraph\'s Embrace',
                text = {
                    {
                        'Gives {C:chips}+#3#{} Chips, equal to {C:attention}#1#{} times',
                        'the total number of enhanced cards in deck.',
                        'If hand played is last hand, gives {C:attention}#2#{} times instead.'
                    }
                }
            },
            j_tstmod_ardent_censer = {
                name = 'Ardent Censer',
                text = {
                    {
                        'Gain a random tag. Additionally gaining a',
                        '{C:chips}Hand{} or a {C:mult}Discard{} grants a random tag.',
                        '{C:inactive}(Next tag: #6#){}'
                    }
                }
            },
            j_tstmod_atmas_reckoning = {
                name = 'Atma\'s Reckoning',
                text = {
                    {
                        'Grants {C:green}#1#%{} {C:mult}Critical Chance{}, every {C:money}$#3#{}',
                        'above {C:money}$#4#{} grants another {C:green}1%{}',
                        'up to {C:green}#2#%{}.',
                        '{C:inactive}({}{C:green}#5# / #6#{}{C:inactive} chance){}'
                        ,'{C:inactive}({}{X:mult,C:white}X#7#{}{C:inactive} damage){}'
                    }
                }
            },
            j_tstmod_infinity_edge = {
                name = 'Infinity Edge',
                text = {
                    {
                        'Grants {C:green}#1#%{} {C:mult}Critical Chance{},',
                        'and {C:green}#2#% {X:mult,C:white}Critical Damage{}',
                        '{C:inactive}({}{C:green}#3# / #4#{}{C:inactive} chance){}',
                        '{C:inactive}({}{X:mult,C:white}X#5#{}{C:inactive} damage){}'
                    }
                }
            },
            j_tstmod_essence_reaver = {
                name = 'Essence Reaver',
                text = {
                    {
                        'Grants {C:green}#2#%{} {C:mult}Critical Chance{}.',
                        '{C:inactive}({}{C:green}#5# / #6#{}{C:inactive} chance){}',
                        '{C:inactive}({}{X:mult,C:white}X#7#{}{C:inactive} damage){}'
                    },
                    {
                        'Spellblade: Grants {C:mult}+#2#{} Mult equal',
                        'to {C:mult}Critical Chance.',
                        'Enhances card played.',
                        '{C:inactive}(Next enh.: #3#)'
                    }
                }
            },
            j_tstmod_axiom_arc = {
                name = 'Axiom Arc',
                text = {
                    {
                        'Beating a blind with just {C:attention}#3#{}',
                        'hands, grants {C:green}1/#2#{} luck, equal',
                        'to {C:green}1/Discards used{}.',
                        '{C:inactive}(Currently #1#/#2#)'
                    }
                }
            },
            j_tstmod_bandlepipes = {
                name = 'Bandlepipes',
                text = {
                    {
                        'Debuffing a {C:attention}Boss Blind{}',
                        'grants {C:attention}#1#{} random tags and',
                        'gives {C:attention}#2#{} permanent hand size.',
                        '{C:inactive}(Hand Size: #3#)',
                        '{C:inactive}(Next tag: #6#){}'
                    }
                }
            },
            j_tstmod_banshees_veil = {
                name = 'Banshee\'s Veil',
                text = {
                    {
                        'Disables {C:attention}Boss Blind{}.',
                        'Has a {C:attention}#1#{} round cooldown.',
                        'Ending a round with {C:attention}#2#{} hand/s',
                        'or less restarts the cooldown.',
                        '{C:inactive}(Cooldown: #3#)'
                    }
                }
            },
            j_tstmod_bastionbreaker = {
                name = 'Bastionbreaker',
                text = {
                    {
                        'On boss blind, gives {X:mult,C:white}X#1#{} mult',
                        'equal to the number of jokers.'
                    },
                    {
                        'Skipping directly to a {C:attention}Boss Blind{}',
                        'grants {X:mult,C:white}X#2#{} Mult instead.'
                    }
                }
            },
            j_tstmod_black_cleaver = {
                name = 'Black Cleaver',
                text = {
                    {
                        'Each instance of {X:mult,C:white}Mult{}',
                        'during scoring grants a stack.',
                        'Each stack decreases total score',
                        'required by {X:purple,C:white}#1#%{} up to {X:purple,C:white}#2#%.',
                        '{C:inactive}(Current: #3#% -> #6#){}'
                    }
                }
            },
            j_tstmod_blackfire_torch = {
                name = 'Blackfire Torch',
                text = {
                    {
                        'Each card {C:attention}held in hand',
                        'gives {C:chips}+#1#{} Chips.',
                        'Every activation increases',
                        'chips amount by {C:attention}#2#{}.',
                        '{C:inactive}Resets at the end of the round.{}'
                    }
                }
            },
            j_tstmod_bloodthirster = {
                name = 'Bloodthirster',
                text = {
                    {
                        'Getting discards above',
                        'the number of discards',
                        'at the start of a round,',
                        'also grants {C:chips}+#2#{} hand.',
                    },
                    {
                        'Every {C:attention}#3#{} hands played',
                        'grants {C:mult}+#4#{} discard.',
                        '{C:inactive}(Hands played: #6#){}'
                    }
                }
            },
            j_tstmod_chempunk_chainsword = {
                name = 'Chempunk Chainsword',
                text = {
                    {
                        'If {C:mult}Mult{} is scored,',
                        '{X:purple,C:white}#1#%{} price reduction per',
                        'activation on next shop.',
                        'Up to {X:purple,C:white}#2#%{}.',
                        '{C:inactive}(Currently #3#%){}'
                    }
                }
            },
            j_tstmod_cosmic_drive = {
                name = 'Cosmic Drive',
                text = {
                    {
                        'At the {C:attention}end of the round{},',
                        'grants a tag per {X:purple,C:white}#1#%{} blind',
                        'max score reduced.',
                        '{C:inactive}(Currently {X:purple,C:white}#5#%{}{C:inactive}){}',
                    }
                }
            },
            j_tstmod_cryptbloom = {
                name = 'Cryptbloom',
                text = {
                    {
                        '{C:chips}+#1#{} Chips and {C:mult}+#4#{} discard/s.'
                    },
                    {
                        'Every round gains {C:chips}+#2#{} Chips,',
                        'every boss blind gains {C:mult}+#3#{} discard.',
                    }
                }
            },
            j_tstmod_dawncore = {
                name = 'Dawncore',
                text = {
                    {
                        'Gives {X:chips,C:white}X#1#{} Chips',
                        'per enhanced card in deck.',
                        '{C:inactive}(Currently {X:chips,C:white}X#1#{}{C:inactive} Chips){}'
                    },
                    {
                        'If the {C:attention}entire deck{} is enhanced,',
                        'grants {C:attention}2{} rettrigers to {C:attention}scored hand{}.',
                        '{C:inactive}(Currently #3#/#4#){}'
                    }
                }
            },
            j_tstmod_dead_mans_plate = {
                name = 'Dead Man\'s Plate',
                text = {
                    {
                        '{C:attention}#1#{} free {C:green}Reroll{}.',
                        'per shop.'
                    },
                    {
                        'Every reroll grants {C:mult}+#3#{} Mult,',
                        'every skip grants {C:mult}+#4#{} Mult.',
                        'Resets at the {C:attention}end of the ante{}.',
                        '{C:inactive}(Currently {C:mult}+#2#{}{C:inactive} Mult){}'
                    }
                }
            },
            j_tstmod_heartsteel = {
                name = 'Heartsteel',
                text = {
                    {
                        '{X:mult,C:white}X#1#{} Mult, gained',
                        'upon playing the {C:attention}third hand{}.'
                    },
                    {
                        'On the {C:attention}third hand{},',
                        'the {C:attention}first card scored{} gives',
                        '{X:mult,C:white}X#6#{} equal {X:purple,C:white}1%{} of {C:money}Money{}',
                        'and {C:money}$#4#{} equal to {X:purple,C:white}#3#%{} of {X:mult,C:white}XMult{}.',
                        'Gain stacks equal',
                        'to gained {X:mult,C:white}XMult{}.',
                        '{C:inactive}XMult won\'t decrease.{}'
                    },
                    {
                        'Gain {C:attention}sell price{} equal',
                        'to {X:purple,C:white}1%{} the stacks.',
                        '{C:inactive}(Currently #5# stacks){}'
                    }
                }
            },
            j_tstmod_deaths_dance = {
                name = 'Death\'s Dance',
                text = {
                    {
                        '{C:green}Reroll price increase{}',
                        'now happens every {C:attention}#1#{}',
                        'rerolls instead of one.'
                    },
                    {
                        'Each saved {C:moeny}${} on a',
                        '{C:green}Reroll{} grants {C:mult}+1{} Mult.',
                        '{C:inactive}Resets upon entering a shop{}',
                        '{C:inactive}(Currently {C:mult}+#3#{} {C:inactive}Mult){}',
                    }
                }
            },
            j_tstmod_echoes_of_helia = {
                name = 'Echoes of Helia',
                text = {
                    {
                        'Every hand store {X:purple,C:white}#3#%',
                        'of score done.',
                        'Next hand gives',
                        'it as {C:chips}Chips{}.',
                        '{C:inactive}(Currently {C:chips}+#1#{} {C:inactive}Chips){}',
                        '{C:inactive}Only stores Chips X Mult score.{}'
                    }
                }
            },
            j_tstmod_eclipse = {
                name = 'Eclipse',
                text = {
                    {
                        'Playing your {C:attention}2nd{} most',
                        'played hand and then your',
                        '{C:attention}most{} played hand gives {C:chips}+1{} hand.',
                        '{C:inactive}(1º: #4#, 2º: #5#){}'
                    },
                    {
                        '{C:mult}+Mult{} equal to {C:attention}most{} scored',
                        'hand and {C:attention}2nd{} most times.',
                        '{C:inactive}(Currently {C:mult}+#2#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_tstmod_edge_of_night = {
                name = 'Edge of Night',
                text = {
                    {
                        '{C:mult}+#1#{} Mult, {C:mult}+#2#{} every time a {C:attention}Glass',
                        '{C:attention}card{} is played and not broken.',
                        '{C:inactive}Resets upon breaking one.{}'
                    },
                    {
                        'Multiplies probabilities by {C:green}#3#{},',
                        'every time a {C:attention}glass card{} breaks by chance',
                        'this is reduced by a {C:green}#4#%{}.'
                    }
                }
            },
            j_tstmod_endless_hunger = {
                name = 'Endless Hunger',
                text = {
                    {
                        'Gain luck equal to {C:attention}BaseMult{} / #4#,',
                        'of the played hand.',
                        '{C:inactive}(Current: {C:green}#3# / #4#{}{C:inactive}){}'
                    },
                    {
                        'After each {C:attention}Boss Blind{} gain {C:money}$#1#{}',
                        'and reduce denominator by',
                        '{C:attention}#2#{}, up to {C:attention}1{}.'

                    }
                }
            },
            j_tstmod_experimental_hexplate = {
                name = 'Experimental Hexplate',
                text = {
                    {
                        'Every {C:attention}#3# highest level{} hand',
                        'played grants: {C:attention}#2#{} {C:green}free reroll/s',
                        'and a {C:chips}planet{} card which has',
                        'a {C.green}#5# / #6#{} chance of being the played hand card. ',
                        '{C:inactive}(Highest: #1#){}'
                    }
                }
            },
            j_tstmod_fiendhunter_bolts = {
                name = 'Fiendhunter Bolts',
                text = {
                    {
                        'This joker gains {X:mult,C:white}X#1#{} Mult',
                        'per {C:attention}consecutive{} highest level',
                        'hand played.',
                        '{C:inactive}(Currently {X:mult,C:white}X#2#{} {C:inactive}Mult){}'
                    },
                    {
                        '{X:mult,C:white}XMult{} given by this joker',
                        'is afected by {C:mult}crits{}.'
                    }
                }
            },
            j_tstmod_force_of_nature = {
                name = 'Force of Nature',
                text = {
                    {
                        '{C.green}Rerolling{} grants a stack,',
                        'buying a {C:purple}booster pack{} grants',
                        'a stack for each card.',
                        '{C:inactive}(Stacks: #2#){}'
                    },
                    {
                        'For every {C:attention}#6#{} stacks grants',
                        '{C:attention}+#5#{} hand size and {C:chips}+#3#{} Chips.',
                        '{C:inactive}Hand size resets upon ending round.'
                    }
                }
            },
            j_tstmod_frozen_heart = {
                name = 'Frozen Heart',
                text = {
                    {
                        '{C:chips}+#1#{} Chips.'
                    },
                    {
                        'Gain a {C:green}Vouchers Bought / #3#{} chance',
                        'of disabling a {C.attention}Boss Blind{}.',
                        'If this triggers, increase',
                        'denominator by {C:attention}#4#{} and Chips by {C:chips}+15{}.'
                    },
                    {
                        'Reduces Voucher prices by {X:purple,C:white}#5#%{}.'
                    }
                }
            },
            j_tstmod_guardian_angel = {
                name = 'Guardian Angel',
                text = {
                    {
                        'Upon {C:purple}death{}, {C:attention}REVIVE{} and,',
                        'enhance half of your deck',
                        'with {C:attention}Glass cards{}.',
                        '{C:inactive}CAN AFFECT ENHANCED CARDS{}'
                    }
                }
            },
            j_tstmod_guinsoos_rageblade = {
                name = 'Guinsoo\'s Rageblade',
                text = {
                    {
                        'After playing the same hand type {C:attention}4{} times',
                        'in a row levels it up every time its played.'
                    }
                }
            },
            j_tstmod_hexoptics_c44 = {
                name = 'Hexoptics C44',
                text = {
                    {
                        '{X:mult,C:white}X#1#{} Mult, equal to diference ',
                        'between {C:attention}left-most{} and {C:attention}right-most{}',
                        'card in hand * {C:attention}#2#{}.'
                    }
                }
            },
            j_tstmod_hextech_gunblade = {
                name = 'Hextech Gunblade',
                text = {
                    {
                        'Sell this joker to obtain {X:purple,C:white}#1#%{} total',
                        'score, {C:chips}+#2#{} hand and {C:mult}+#3#{} discard.'
                    }
                }
            },
            j_tstmod_hextech_rocketbelt = {
                name = 'Hextech Rocketbelt',
                text = {
                    {
                        '{C:chips}+#1#{} Chips and {X:chips,C:white}X#3#{} Chips',
                        'each {C:green}skip{} increase Chips by {C:chips}+#2#',
                        'and each {C:green}other skip{} increase',
                        'XChips by {X:chips,C:white}X#4#{}.'
                    }
                }
            },
            j_tstmod_horizon_focus = {
                name = 'Horizon Focus',
                text = {
                    {
                        '{X:chips,C:white}X#1#{} Chips, equal to diference',
                        'between {C:attention}left-most{} and {C:attention}right-most{}',
                        'card played * {C:attention}#2#{}.'
                    }
                }
            },
            j_tstmod_hubris = {
                name = 'Hubris',
                text = {
                    {
                        '{C:mult}+#1#{} Mult, at the end',
                        'of a round gain {C:mult}+#1#.',
                        'If it is a {C:attention}Boss Blind{}',
                        'gain {C:attention}twice{} the amount.'
                    },
                    {
                        '{C:green}Skipping{} blind or {C:green}rerolling',
                        '{C:green}Boss{} {C:mult}resets this jokers mult.'
                    }
                }
            },
            j_tstmod_hullbreaker = {
                name = 'Hullbreaker',
                text = {
                    {
                        'Every {C:attention}#3#{} hands gives',
                        '{C:mult}+#1#{} Mult equal to {C:money}money{}.',
                        'During a {C:attention}Boss Blind{} also gives',
                        '{X:mult,C:white}X#2#{} Mult equal to {X:purple,C:white}#4#%{} of {C:money}money{}.'
                    }
                }
            },
            j_tstmod_iceborn_gauntlet = {
                name = 'Iceborn Gauntlet',
                text = {
                    {
                        'Spellblade: {C:green}#4# / #5#{} chance of giving',
                        '{C:money}$#2#{}, {C:chips}+#1#{} Chips and disable {C:attention}Boss Blind{}.'
                    }
                }
            },
            j_tstmod_immortal_shieldbow = {
                name = 'Immortal Shieldbow',
                text = {
                    {
                        '{C:green}#8#% {C:mult}Crit Chance.',
                        '{C:inactive}(Crit Chance: #12#/#13# (#10#%), Crit DMG: #9#%)'
                    },
                    {
                        '{C:mult}+#1#{} Mult, equal to',
                        '{X:purple,C:white}#4#%{} of {C:attention}Crit DMG{}.'
                    },
                    {
                        'Every time you {C:attention}double',
                        'your current score gain',
                        '{C:mult}+#2#{} discard/s.',
                        '{C:inactive}(Score: #5#)'
                    }
                }
            },
            j_tstmod_imperial_mandate = {
                name = 'Imperial Mandate',
                text = {
                    {
                        '{C:chips}+#1#{} Chips, every {C:attention}Boss blind',
                        'disabled grants {C:chips}+#2#{} Chips.'
                    },
                    {
                        'Playing a {C:chips}hand {C:attention}after{} a {C:mult}discard',
                        'gives {X:purple,C:white}#3#%{} of missing score.',
                        'During a {C:attention}Boss Blind{} gives',
                        '{C:attention}double{} the amount instead.'
                    }
                }
            },
            j_tstmod_jaksho_the_protean = {
                name = 'Jak\'Sho, The Protean',
                text = {
                    {
                        '{X:chips,C:white}X#1#{} Chips and {X:mult,C:white}X#2#{} Mult,',
                        'disabling a {C:attention}Boss Blind',
                        'multiplies this by {X:money,C:white}X#4#.'
                    }
                }
            },
            j_tstmod_kaenic_rookern = {
                name = 'Kaenic Rookern',
                text = {
                    {
                        'Increase {C:attention}money{} given',
                        '{C:attention}per hand{} at the end of',
                        'a round by {C:money}$#1#.'
                    }
                }
            },
            j_tstmod_knights_vow = {
                name = 'Knight\'s Vow',
                text = {
                    {
                        'Sell the joker to the left of this',
                        'to transform the right one',
                        'to a Rare or Legendary joker.',
                        '{C:inactive}({C:green}#1#/#2#{}{C:inactive} of Legendary)',
                        '{C:inactive}({C:green}#1#/#3#{}{C:inactive} of Negative)'
                    }
                }
            },
            j_tstmod_kraken_slayer = {
                name = 'Kraken Slayer',
                text = {
                    {
                        'Each {C:attention}Ace{} played gives {C:chips}+#1#{} Chips',
                        'and {C:mult}+#2#{} Mult, scaling with {X:purple,C:white}%{} of',
                        'total score done. {C:inactive}(0% - #3#00%)'
                    }
                }
            },
            j_tstmod_liandrys_torment = {
                name = 'Liandry\'s Torment',
                text = {
                     {
                        'Each enhanced card held in hand',
                        'gives {X:purple,C:white}#1#%{} of missing score.'
                    },
                    {
                        'If the card has an {C:attention}edition',
                        'or a {C:attention}seal{}, gives {X:purple,C:white}#2#%{} instead.'
                    }
                }
            },
            j_tstmod_lich_bane = {
                name = 'Lich Bane',
                text = {
                    {
                        'Spellblade: {C:attention}+#1#{} hand size until',
                        'the {C:attention}end of the round{}.'
                    }
                }
            },
            j_tstmod_locket_of_the_iron_solari = {
                name = 'Locket of the Iron Solari',
                text = {
                    {
                        'Uppon selling gives the {C:purple}Spell Shield{}',
                        'edition to every joker. {C:inactive}(If possible){}'
                    }
                }
            },
            j_tstmod_lord_dominiks_regards = {
                name = 'Lord Dominik\'s Regards',
                text = {
                    {
                        '{C:mult}Crits{} also give {X:purple,C:white}#1#%{} of missing score',
                        'multiplied by {C:mult}crit damage{}.'
                    }
                }
            },
            j_tstmod_ludens_echo = {
                name = 'Luden\'s Echo',
                text = {
                    {
                        'Played {C:chips}Bonus cards{} enhance',
                        '{C:attention}adjacent{} cards as bonus.'
                    },
                    {
                        '{C:chips}+#2#{} Chips, {C:chips}+#3#{} per each',
                        '{C:chips}Bonus card{} in deck.',
                        '{C:inactive}(Bonus: #4#){}'
                    }
                }
            },
            j_tstmod_malignance = {
                name = 'Malignance',
                text = {
                    {
                        '{C:chisp}Bonus cards{} held in hand',
                        'give {X:chips,C:white}X#1#{} Chips.'
                    }
                }
            },
            j_tstmod_manamune = {
                name = 'Manamune',
                text = {
                    {
                        'Gives {C:mult}+#9#{} Mult, equal to the total',
                        'number of enhanced cards in deck.'
                    },
                    {
                        'Every {C:attention}#2#{} cards scored, enhances',
                        'the {C:attention}#9#{} left-most cards scored.',
                        '{C:inactive}(Cards scored: #5#)',
                        '{C:inactive}(Next enh.: #10#)'
                    },
                    {
                        'Transforms into {C:mult}Muramana{}',
                        'after {C:attention}#3#{} triggers.',
                        '{C:inactive}(Triggers: #6#)'
                    }
                }
            },
            j_tstmod_muramana = {
                name = 'Muramana',
                text = {
                    {
                        'Gives {C:mult}+#3#{} Mult, equal to {C:attention}#1#{} times',
                        'the total number of enhanced cards in deck.'
                    },
                    {
                        'Enhanced cards scored gain {C:chips}#4#{} Chips.'
                    }
                }
            },
            j_tstmod_maw_of_malmortius = {
                name = 'Maw of Malmortius',
                text = {
                    {
                        '{C:chips}+#1#{} Chips and {C:mult}+#3#{} Mult,',
                        '{C:attention}Boss Blind{} effects increase this',
                        'by {C:chips}+#2#{} and {C:mult}+#4#{}.'
                    }
                }
            },
            j_tstmod_mejais_soulstealer = {
                name = 'Mejai\'s Soulstealer',
                text = {
                    {
                        '{C:attention}#1#{} hand and {C:money}$#3#{} after',
                        'a {C:attention}Boss Blind{}.',
                        '{C:green}Skipping{} a Blind reduces both by {C:attention}2{}.'
                    }
                }
            },
            j_tstmod_mercurial_scimitar = {
                name = 'Mercurial Scimitar',
                text = {
                    {
                        'Eats played {C:purple}Debuffed cards{}',
                        'and gains {C:attention}+#1#{} temporal hand size',
                        'for each debuff eaten.'
                    }
                }
            },
            j_tstmod_mikaels_blessing = {
                name = 'Mikael\'s Blessing',
                text = {
                    {
                        'Sell this joker to {C:purple}Debuff{}',
                        'every card held in hand and',
                        'gain {C:money}$1{} for each.'
                    }
                }
            },
            j_tstmod_moonstone_renewer = {
                name = 'Moonstone Renewer',
                text = {
                    {
                        'Eats enhancements played',
                        'gains {X:mult,C:white}X#2#{} Mult per each.',
                        'Each enhancement in a',
                        'row increases gain by {X:mult,C:white}X#3#{}.',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#1#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_tstmod_morellonomicon = {
                name = 'Morellonomicon',
                text = {
                    {
                        'Triggers held in hand {C:chips}s{C:purple}e{C:money}a{C:purple}l{C:chips}s{}',
                        'every hand played.'
                    }
                }
            },
            j_tstmod_mortal_reminder = {
                name = 'Mortal Reminder',
                text = {
                    {
                        "Steal {C:money}$#1#{} of {C:attention}sell value",
                        "to every {C:attention}Joker{} and",
                        "{C:attention}Consumable{} card at",
                        "end of round",
                    }
                }
            },
            j_tstmod_nashors_tooth = {
                name = 'Nashor\'s Tooth',
                text = {
                    {
                        'Each {C:chips}Common{} joker',
                        'gives {C:chips}+#1#{} Chips.'
                    }
                }
            },
            j_tstmod_navori_flickerblade = {
                name = 'Navori Flickerblade',
                text = {
                    {
                        "When {C:attention}Blind{} is selected,",
                        "set Hands to the last",
                        "amount of cards scored",
                    }
                }
            },
            j_tstmod_overlords_bloodmail = {
                name = 'Overlord\'s Bloodmail',
                text = {
                    {
                        'Gives {X:mult,C:white}X#2#{} Mult per',
                        '{C:money}$1{} of sell value of all jokers.',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#1#{} {C:inactive}Mult){}'
                    },
                    {
                        'Gives up to {X:purple,C:white}100%{} more',
                        'per scored % amount.',
                        '{C:inactive}(Currently{} {X:purple,C:white}+#3#%{}{C:inactive}){}'
                    }
                }
            },
            j_tstmod_phantom_dancer = {
                name = 'Phantom Dancer',
                text = {
                    {
                        "After exiting a shop there is a",
                        "{C:green}#1# in #2#{} chance of obtaining a random tag.",
                        "{C:attention}Skipping decreases chances by #5#{}."
                    }
                }
            },
            j_tstmod_profane_hydra = {
                name = 'Profane Hydra',
                text = {
                    {
                        '{C:attention}#2#{} Wild Card/s will give',
                        '{X:mult,C:white}X#1#{} Mult when scored.',
                        'Each {X:green,C:mult}Hydra{} owned',
                        'increases amount by {C:attention}#4#{}.'
                    }
                }
            },
            j_tstmod_protoplasm_harness = {
                name = 'Protoplasm Harness',
                text = {
                    {
                        'If you have exactly {C:chips}#2#{} hands and',
                        '{C:mult}#3#{} discards and {X:purple,C:white}#1#%{} or less score done,',
                        'gives: {C:money}$#5#{}, {C:mult}+#4#{} discard/s, {C:attention}+#6#{} hand size',
                        'and disables {C:attention}Boss Blind{}.'
                    }
                }
            },
            j_tstmod_randuins_omen = {
                name = 'Randuin\'s Omen',
                text = {
                    {
                        'Upon selling reduces {C:green}shop',
                        '{C:green}prices{} by {X:purple,C:white}#1#%{}.'
                    }
                }
            },
            j_tstmod_rapid_firecannon = {
                name = 'Rapid Firecannon',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_ravenous_hydra = {
                name = 'Ravenous Hydra',
                text = {
                    {
                        '{C:attention}#2#{} Wild Card/s will give',
                        '{C:chips}+#1#{} Chips when scored.',
                        'Each {X:green,C:mult}Hydra{} owned',
                        'increases amount by {C:attention}#4#{}.',
                    },
                    {
                        'The {C:attention}first hand{} of the round,',
                        'Wild Cards will {C:green}infect{}',
                        'up to {C:attention}#5#{} adjacent cards.'
                    }
                }
            },
            j_tstmod_redemption = {
                name = 'Redemption',
                text = {
                    {
                        'After {C:attention}#2#{} rounds, sell this',
                        'joker to double your money',
                        'and destroy selected cards.'
                    }
                }
            },
            j_tstmod_riftmaker = {
                name = 'Riftmaker',
                text = {
                    {
                        '{C:chips}+#1#{} Chips, equal to',
                        '#5#% of money. Every hand increase',
                        'by #2#% up to #3# times.',
                        'Then it gives {C:chips}+#4#{} hand.'
                    }
                }
            },
            j_tstmod_rite_of_ruin = {
                name = 'Rite of Ruin',
                text = {
                    {
                        'Grants {C:green}#1#%{} {C:money}Enhanced{} {C:mult}Critical Chance{}',
                        'and {X:mult,C:white}Critical Damage{} per {C:attention}enhanced{} card scoring. ',
                        '{C:inactive}({}{C:green}#4# / #5#{}{C:inactive} {C:money}enhanced{} chance){}',
                        '{C:inactive}({}{X:mult,C:white}X#6#{}{C:inactive} damage){}'
                    }
                }
            },
            j_tstmod_rod_of_ages = {
                name = 'Rod of Ages',
                text = {
                    {
                        'Gives {C:chips}+#1#{} Chips.',
                        'At the end of a round gives {C:money}$#3#{}',
                        'and increase Chips by {C:chips}+#2#{}.',
                        'Up to {C:attention}#4#{} times.'
                    },
                    {
                        'At max stacks, playing an',
                        '{C:attention}entire hand{} of cards with the',
                        'same enhancement, counts as a {C:attention}flush{}.'
                    }
                }
            },
            j_tstmod_runaans_hurricane = {
                name = 'Runaan\'s Hurricane',
                text = {
                    {
                        'If the {C:attention}first hand played{} is',
                        'a single card, copy it {C:attention}twice{}',
                        'but with the worng rank and {C:mult}s{C:chips}u{}i{C:money}t{}.'
                    }
                }
            },
            j_tstmod_rylais_crystal_scepter = {
                name = 'Rylai\'s Crystal Scepter',
                text = {
                    {
                        'Gives {X:mult,C:white}X#1#{} mult per hand played.'
                    }
                }
            },
            j_tstmod_serpents_fang = {
                name = 'Serpent\'s Fang',
                text = {
                    {
                        'If total blind score is decreased to',
                        '{C:purple}#3#%{}, disables boss blind.'
                    }
                }
            },
            j_tstmod_seryldas_grudge = {
                name = 'Serylda\'s Grudge',
                text = {
                    {
                        'If score done is {C:green}#1#%{} or higher,',
                        'gives {X:purple,C:white}#2#%{} of missing score,',
                        'equal to the number of {C:attention}cards in hand{}.'
                    }
                }
            },
            j_tstmod_shurelyas_battlesong = {
                name = 'Shurelya\'s Battlesong',
                text = {
                    {
                        "{C:attention}+#1#{} hand size per Joker owned,",
                        "reduces by {C:red}#2#{} every round.",
                    }
                }
            },
            j_tstmod_spear_of_shojin = {
                name = 'Spear of Shojin',
                text = {
                    {
                        'Gives {X:mult,C:white}X#1#{} mult and {C:green}#2#{} luck.',
                        'per consumable card owned.',
                        '{C:inactive}(Current: {X:mult,C:white}X#3#{}{C:inactive} mult and {C:green}#4#{}{C:inactive} luck)',
                    }
                }
            },
            j_tstmod_spectral_cutlass = {
                name = 'Spectral Cutlass',
                text = {
                    {
                        'Sell this to go back {C:attention}#1#{} ante/s.',
                        'Every {C:attention}#2#{} skips increases by {C:attention}1{}.'
                    }
                }
            },
            j_tstmod_spirit_visage = {
                name = 'Spirit Visage',
                text = {
                    {
                        'Upon gaining a {C:blue}hand{} or a {C:red}discard',
                        'has a {C:green}#3# / #4#{} chance of giving an extra {C:attention}#2#{}.'
                    }
                }
            },
            j_tstmod_staff_of_flowing_water = {
                name = 'Staff of Flowing Water',
                text = {
                    {
                        'Gives {C:chips}#1#{} chips per hand remaining.',
                        'Gives {C:green}#2#{} luck per hand played.'
                    }
                }
            },
            j_tstmod_statikk_shiv = {
                name = 'Statikk Shiv',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_stormrazor = {
                name = 'Stormrazor',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_stormsurge = {
                name = 'Stormsurge',
                text = {
                    {
                        'If score done is {C:purple}#1#%{} or higher,',
                        'gives up to {C:chips}#2#{} chips per {C:purple}%{} of score done.'
                    }
                }
            },
            j_tstmod_stridebreaker = {
                name = 'Stridebreaker',
                text = {
                    {
                        '{C:attention}#2#{} Wild Card/s will give',
                        '{X:chips,C:white}X#1#{} Chips when scored.',
                        'Each {X:green,C:mult}Hydra{} owned',
                        'increases amount by {C:attention}#4#{}.'
                    },
                    {
                    
                        '{C:green}Wild Cards{} held in hand will',
                        'not count as a hand slot.',
                        '{C:inactive}(Each one gives +1 temp. hand size)'
                    }
                }
            },
            j_tstmod_sundered_sky = {
                name = 'Sundered Sky',
                text = {
                    {
                        'On the first hand played grants',
                        '{C:green}100%{} {C:mult}Critical Chance{} at {C:green}50% {X:mult,C:white}Critical Damage{}',
                        '{C:inactive}({}{C:green}#4# / #5#{}{C:inactive} chance){}',
                        '{C:inactive}({}{X:mult,C:white}X#6#{}{C:inactive} damage){}'
                    }
                }
            },
            j_tstmod_sunfire_aegis = {
                name = 'Sunfire Aegis',
                text = {
                    {
                        "Gives {X:purple,C:white}#1#%{} of required score",
                        "if played hand triggers the",
                        "{C:attention}Boss Blind{} ability",
                    }
                }
            },
            j_tstmod_sword_of_blossoming_dawn = {
                name = 'Sword of Blossoming Dawn',
                text = {
                    {
                        'Every {C:money}$#1#{} spend, gives',
                        '{C:attention}#2#{} hand size.',
                        '{C:inactive}(Currently: {C:money}$#3#{}{C:inactive})'
                    }
                }
            },
            j_tstmod_terminus = {
                name = 'Terminus',
                text = {
                    {
                        'Alterantes between {C:attention}states{} every hand:',
                        ' - Gives {C:chips}#2#{} chips and {C:mult}#3#{} mult.',
                        ' - Gives {X:purple,C:white}#5#%{} or score required and',
                        '   reduces blind by {X:purple,C:white}#4#%{}.'
                    }
                }
            },
            j_tstmod_the_collector = {
                name = 'The Collector',
                text = {
                    {
                        'Grants {C:green}#1#%{} {C:mult}Critical Chance{}',
                        '{C:inactive}({}{C:green}#5# / #6#{}{C:inactive} chance){}',
                        '{C:inactive}({}{X:mult,C:white}X#7#{}{C:inactive} damage){}'
                    },
                    {
                        'If score missing is {X:purple,C:white}#3#%{}',
                        'or less, execute blind and gain {C:money}$#2#{}.'
                    }
                }
            },
            j_tstmod_thornmail = {
                name = 'Thornmail',
                text = {
                    {
                        'Gains {C:chips}#2#{} chips and {C:money}$#1#{}',
                        'per {C:attention}debuffed card played.',
                        '{C:inactive}(Current: {C:chips}#4#{} {C:inactive}chips, {C:money}$#3#{}{C:inactive})'
                    }
                }
            },
            j_tstmod_titanic_hydra = {
                name = 'Titanic Hydra',
                text = {
                    {
                        '{C:attention}#2#{} Wild Card/s in hand will',
                        'give {C:money}$#1#{} when scored.',
                        'Each {X:green,C:mult}Hydra{} owned',
                        'increases amount by {C:attention}#4#{}.',
                    }
                }
            },
            j_tstmod_umbral_glaive = {
                name = 'Umbral Glaive',
                text = {
                    {
                        '{C:green}#1# in #2#{} chance of drawing a flipped card.',
                        'Playing only flipped cards applies {C:chips}splash{}.',
                        '{C:inactive}Flipped cards played remain flipped.'
                    }
                }
            },
            j_tstmod_unending_despair = {
                name = 'Unending Despair',
                text = {
                    {
                        'Every {C:attention}#1#{} hands, gives {C:red}#2#{} discard/s',
                        'and grants {C:purple}score{} equal to {C:attention}#3#{}',
                        'times money owned.'
                    }
                }
            },
            j_tstmod_void_staff = {
                name = 'Void Staff',
                text = {
                    {
                        'Gives {X:chips,C:white} X#1# {}, scaling',
                        'with score done up to {X:purple,C:white} 500% {}.'
                    }
                }
            },
            j_tstmod_voltaic_cyclosword = {
                name = 'Voltaic Cyclosword',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_warmogs_armor = {
                name = 'Warmogs Armor',
                text = {
                    {
                        'You can go up to {C:money}$#2#{} in debt.',
                        'Ending a shop in debt in a row,',
                        'increases minimum money by {C:money}$#1#{}.'
                    }
                }
            },
            j_tstmod_whispering_circlet = {
                name = 'Whispering Criclet',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_diadem_of_songs = {
                name = 'Diadem of Songs',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_winters_approach = {
                name = 'Winter\'s Approach',
                text = {
                    {
                        'Enhances the {C:attention}#1#{} right-most cards',
                        'in hand with {C:money}gold{}. Up to 3 times.',
                        'Then it transforms to {C:attention}Fimbulwinter{}.'
                    }
                }
            },
            j_tstmod_fimbulwinter = {
                name = 'Fimbulwinter',
                text = {
                    {
                        'Gives {X:chips,C:white}X#1#{} chips per',
                        '{C:money}gold{} card in deck.'
                    }
                }
            },
            j_tstmod_wits_end = {
                name = 'Wit\'s End',
                text = {
                    {
                        "{C:green}Uncommon{} Jokers",
                        "each give {C:mult}#1#{} Mult.",
                        "{C:mult}Rare{} Jokers",
                        "each give {X:mult,C:white} X#2# {} Mult.",
                    }
                }
            },
            j_tstmod_yun_tal_wildarrows = {
                name = 'Yun Tal Wildarrows',
                text = {
                    {
                        'Playing a {C:attention}#4#{} has a {C:green}#6#%{} chance',
                        'of increasing {C:attention}hand size{} by {C:attention}#3#{}.',
                        'Every {C:attention}#4#{} played increases',
                        'chance by {C:green}#2#%{}.'
                    }
                }
            },
            j_tstmod_zekes_convergence = {
                name = 'Zeke\'s Convergence',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_zhonyas_hourglass = {
                name = 'Zhonya\'s Hourglass',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            -- Legendary
            j_tstmod_reapers_toll = {
                name = 'Reaper\'s Toll',
                text = {
                    {
                        '{X:purple,C:white}#1#%{} of current score.'
                    },
                    {
                        'Permanently start the blind with {X:purple,C:white}#2#%{}',
                        'of required score done. Increases',
                        'by {C:attention}1%{} each joker activation. {C:inactive}(Max: #3#%)',
                    }
                }
            },
            j_tstmod_talisman_of_ascension = {
                name = 'Talisman of Ascension',
                text = {
                    {
                        'Using a {C:attention}consumable{} gives {C:attention}1 point{}, points',
                        'are randomly distributed every time.',
                    },
                    {
                        'Currently has {C:attention}#1# points{}:',
                        '- {C:chips}+#2#{} Chips.',
                        '- {C:mult}+#4#{} Mult.',
                        '- {X:chips,C:white}X#3#{} Chips.',
                        '- {X:mult,C:white}X#5#{} Mult.',
                        '- {C:money}$#6#{}.',
                        '- {C:chips}+#7#{} hand/s.',
                        '- {C:mult}+#8#{} discard/s.',
                        '- {C:attention}+#9#{} hand size.'
                    }
                }
            },
            j_tstmod_black_hole_gauntlet = {
                name = 'Black Hole Gauntlet',
                text = {
                    {
                        'At the start of a',
                        'blind draws {C:attention}#2#{} cards.',
                        'Every card sold',
                        'increases this by {C:attention}#1#{}.',
                        '{C:inactive}Resets at the end of the ante.{}'
                    }
                }
            },
            j_tstmod_cloak_of_starry_night = {
                name = 'Cloak of Starry Night',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_crown_of_the_shattered_queen = {
                name = 'Crown of the Shattered Queen',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_cruelty = {
                name = 'Cruelty',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_darksteel_talons = {
                name = 'Darksteel Talons',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_decapitator = {
                name = 'Decapitator',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_demon_kings_crown = {
                name = 'Demon King\'s Crown',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_demonic_embrace = {
                name = 'Demonic Embrace',
                text = {
                    {
                        '{X:chips,C:white}X#1#{} Chips every',
                        'time {C:chips}chips{} are scored.',
                        '{X:mult,C:white}X#3#{} Mult every',
                        'time {C:mult}mult{} is scored.'
                    },
                    {
                        'Scales with total {X:purple,C:white}%{} of',
                        'score done, up to {X:purple,C:white}450%{}.'
                    }
                }
            },
            j_tstmod_detonation_orb = {
                name = 'Detonation Orb',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_diamond_tipped_spear = {
                name = 'Diamond-Tipped Spear',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_divine_sunderer = {
                name = 'Divine Sunderer',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_dragonheart = {
                name = 'Dragonheart',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_duskblade_of_draktharr = {
                name = 'Duskblade of Draktharr',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_eleisas_miracle = {
                name = 'Eleisas Miracle',
                text = {
                    {
                        'On blind start, for every {C:money}$#1#{} you have,',
                        'gain {C:blue}+1 Hand{} then {C:red}+1 Discard{} (alternating)',
                        'Max {C:blue}+#2#{} Hands and {C:red}+#2#{} Discards',
                        '{C:inactive}(Currently {C:blue}+#3#{C:inactive} Hands, {C:red}+#4#{C:inactive} Discards)'
                    }
                }
            },
            j_tstmod_empyrean_promise = {
                name = 'Empyrean Promise',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_everfrost = {
                name = 'Everfrost',
                text = {
                    {
                        'Disables the next {C:attention}#1#{} boss blinds',
                        'and gives their {C:attention}skip tag{}',
                    },
                    {
                        '{C:chips}+#2#{} Chips against a',
                        '{C:attention}disabled{} boss blind'
                    }
                }
            },
            j_tstmod_flesheater = {
                name = 'Flesheater',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_force_of_entropy = {
                name = 'Force of entropy',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_fulmination = {
                name = 'Fulmination',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_galeforce = {
                name = 'Galeforce',
                text = {
                    {
                        'Skipping a blind makes this joker {C:attention}Perishable{}',
                        'Then gives {C:mult}+#1#{} Mult per hand, scaling up to',
                        '{X:mult,C:white}x#2#{} with the {C:attention}blind score{} already done',
                        '{C:inactive}(Currently {C:mult}+#3#{C:inactive} Mult)'
                    }
                }
            },
            j_tstmod_gamblers_blade = {
                name = 'Gamblers Blade',
                text = {
                    {
                        'Each time another joker {C:attention}activates{},',
                        '{C:green}#5#/#6#{} to store {C:money}$#1#{} - {C:money}$#2#{} {C:inactive}(random)',
                        '{C:attention}Skipping{} a blind loses {C:attention}#3#%{} of it',
                        'Defeating a {C:attention}Boss Blind{} pays it all',
                        '{C:inactive}(Stored: {C:money}$#4#{C:inactive})'
                    }
                }
            },
            j_tstmod_gargoyle_stoneplate = {
                name = 'Gargoyle Stoneplate',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_goredrinker = {
                name = 'Goredrinker',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_hamstringer = {
                name = 'Hamstringer',
                text = {
                    {
                        'Each Crit grants a stack',
                        'Each card held in hand gives',
                        '#1# Mult x #2# (Crit dmg)'
                    }
                }
            },
            j_tstmod_hemomancers_helm = {
                name = 'Hemomancers Helm',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_hexbolt_companion = {
                name = 'Hexbolt Companion',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_innervating_locket = {
                name = 'Innervating Locket',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_kinkou_jitte = {
                name = 'Kinkou Jitte',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_lightning_rod = {
                name = 'Lightning Rod',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_mirage_blade = {
                name = 'Mirage Blade',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_moonflair_spellblade = {
                name = 'Moonflair Spellblade',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_night_harvester = {
                name = 'Night Harvester',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_prowlers_claw = {
                name = 'Prowlers Claw',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_puppeteer = {
                name = 'Puppeteer',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_pyromancers_cloak = {
                name = 'Pyromancers Cloak',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_radiant_virtue = {
                name = 'Radiant Virtue',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_reality_fracture = {
                name = 'Reality Fracture',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_regicide = {
                name = 'Regicide',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_reverberation = {
                name = 'Reverberation',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_runecarver = {
                name = 'Runecarver',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_sanguine_gift = {
                name = 'Sanguine Gift',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_shield_of_molten_stone = {
                name = 'Shield of Molten Stone',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_sword_of_the_divine = {
                name = 'Sword of the Divine',
                text = {
                    {
                        'Crit damage is multiplied by a',
                        'random number between {X:mult,C:white}x1{} and',
                        '{C:attention}#1#%{} of your {C:attention}crit chance{}',
                        '{C:inactive}(Currently up to {X:mult,C:white}x#2#{C:inactive})'
                    }
                }
            },
            j_tstmod_turbo_chemtank = {
                name = 'Turbo Chemtank',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_twilights_edge = {
                name = 'Twilights Edge',
                text = {
                    {
                        'NOPE!'
                    }
                }
            },
            j_tstmod_twin_mask = {
                name = 'Twin Mask',
                text = {
                    {
                        'NOPE!'
                    }
                }
            }
        },
        Other = {
            m_spellblade = {
                name = "Spellblade",
                text = {
                    'Triggers upon playing',
                    'a {C:attention}High Card{} after',
                    'any other{C:attention} hand type{}.'
                }
            },
            m_crit = {
                name = "Critical Strike",
                text = {
                    'Multiply chips card gives',
                    'by Critical Damage, and give',
                    'it as {C:mult}+Mult{}.'
                }
            },
            m_ecrit = {
                name = "Enhanced Critical Strike",
                text = {
                    'Multiply whatever card enhancement',
                    'gives by Critical Damage'
                }
            },
            m_hydra = {
                name = "Hydra",
                text = {
                    'The more {X:green,C:mult}Hydras{} you',
                    'have, the more effective',
                    'their abilities will be.'
                }
            }
        },
        Edition = {
            e_tstmod_spell_shield = {
                name = "Spell Shield",
                text = {
                    "Prevents 1 debuff."
                }
            },
        },
        Enhanced = {
            m_tstmod_energized = {
                name = "Energized",
                text = {
                    'If kept in hand gain more stats.',
                    'Gives:',
                    ' - {C:chips}+#1#{} Chips.',
                    ' - {C:mult}+#3#{} Mult.',
                    ' - {X:chips,C:white}X#11#{} Chips.',
                    ' - {X:mult,C:white}X#9#{} Mult.',
                    ' - {C:money}$#5#{}.',
                    ' - {C:attention}+#7#{} hand size.',
                }
            }
        },
        Blind = {
			bl_tstmod_thebot = {
				name = "The Bot",
				text = {
					"All Common Jokers",
					"are debuffed",
				},
			},
        },
        Stake = {
			stake_tstmod_leagueStake1 = {
				name = "League Stake",
				colour = "Yellow", --this is used for auto-generated sticker localization
				text = {
					"All blinds after first ante",
					"are a {C:attention}Boss blind",
				},
			},
        },
    },
    v_dictionary = {
			tstmod_sticker_name = "#1# Sticker",
			tstmod_sticker_desc = {
				"Debuffs jokers in",
				"{C:attention}odd{} slots"
			},
        },
    misc = {
        achievement_names = {
            hidden_achievement = "???",
        },
        achievement_descriptions = {
            hidden_achievement = "Play more to find out!",
        },
        dictionary = {
            b_spellblade = 'Spellblade',
            b_hydra = 'Hydra',
            b_crit = 'CRITICAL!',
            b_exectued = 'EXECUTED',
            k_bonus = 'Bonus',
            k_lucky = 'Lucky!',
            k_enhanced = 'Enhanced',
            k_infected = 'Infected',
            a_hand = 'Hand',
            a_active = 'Active'
		},
        labels = {
            tstmod_spell_shield = 'Spell Shield'
        }
	},
}