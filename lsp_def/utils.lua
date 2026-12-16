---@meta

--- Util Classes

--- Internal class referring args passed as `context` in a SMODS object's `calculate` function.
--- Not all arguments typed here are present in all contexts, see [Calculate Function](https://docs.smods.dev/API%20Documentation/Calculate-Functions#contexts) for details.
---@class CalcContext: table
---@field cardarea? CardArea|PlayAreas|table The CardArea currently being checked.
---@field full_hand? Card[]|table[] All played or selected cards.
---@field scoring_hand? Card[]|table[] All scoring cards in played hand.
---@field scoring_name? PokerHands|string Key to the scoring poker hand.
---@field poker_hands? table<PokerHands|string, Card[]|table[]> All poker hand parts the played hand can form.
---@field main_eval? true `true` when no secondary card is evaluated.
---@field other_card? Card|table The individual card being checked during scoring.
---@field other_joker? Card|table The individual Joker being checked during scoring.
---@field card_effects? table Table of effects that have been calculated.
---@field destroy_card? Card|table The individual card being checked for destruction.
---@field destroying_card? Card|table The individual card being checked for destruction. Only present when calculating G.play.
---@field removed? Card[]|table[] Table of destroyed playing cards.
---@field game_over? boolean Whether the run is lost or not.
---@field beat_boss? boolean Whether a boss was defeated.
---@field blind? Blind|table Current blind being selected.
---@field hook? boolean `true` when "The Hook" discards cards.
---@field card? Card|table The individual card being checked outside of scoring.
---@field cards? table[]|Card[] Table of cards representing how many cards were created.
---@field consumeable? Card|table The Consumable being used. Only a value when `context.using_consumeable` is `true`.
---@field blueprint_card? Card|table The card currently copying the eval effects.
---@field no_blueprint? true Effects akin to Blueprint or Brainstorm should not trigger in this context.
---@field other_context? CalcContext|table The context the last eval happened on.
---@field other_ret? table The return table from the last eval.
---@field before? true Check if `true` for effects that happen before hand scoring.
---@field after? true Check if `true` for effects that happen after hand scoring.
---@field main_scoring? true Check if `true` for effects that happen during scoring.
---@field debuffed_main_scoring? true Check if `true` for effects that happen during "scoring" of debuffed cards.
---@field individual? true Check if `true` for effects on individual playing cards during scoring.
---@field debuffed_individual? true Check if `true` for effects on a debuffed individual playing cards during scoring.
---@field repetition? true Check if `true` for adding repetitions to playing cards.
---@field debuffed_repetition? true Check if `true` for adding repetitions to debuffed playing cards.
---@field edition? true `true` for any Edition-specific context (e.x. context.pre_joker and context.post_joker).
---@field pre_joker? true Check if `true` for triggering editions on jokers before they score.
---@field post_joker? true Check if `true` for triggering editions on jokers after they score.
---@field joker_main? true Check if `true` for triggering normal scoring effects on Jokers.
---@field final_scoring_step? true Check if `true` for effects after cards are scored and before the score is totalled.
---@field remove_playing_cards? true Check if `true` for effects on removed cards.
---@field debuffed_hand? true Check if `true` for effects when playing a hand debuffed by a blind.
---@field end_of_round? true Check if `true` for effects at the end of the round.
---@field setting_blind? true Check if `true` for effects when the blind is selected.
---@field pre_discard? true Check if `true` for effects before cards are discarded.
---@field discard? true Check if `true` for effects on each individual card discarded.
---@field open_booster? true Check if `true` for effects when opening a Booster Pack.
---@field skipping_booster? true Check if `true` for effects after a Booster Pack is skipped.
---@field buying_card? true Check if `true` for effects after buying a card.
---@field selling_card? true Check if `true` for effects after selling a card.
---@field buying_self? true Check if `true` for effects the calculating card is bought.
---@field selling_self? true Check if `true` for effects the calculating card is sold.
---@field reroll_shop? true Check if `true` for effects after rerolling the shop.
---@field ending_shop? true Check if `true` for effects after leaving the shop.
---@field first_hand_drawn? true Check if `true` for effects after drawing the first hand.
---@field hand_drawn? Card[] List of cards that just got drawn during a blind
---@field other_drawn? Card[] List of cards that just got drawn outside a blind
---@field using_consumeable? true Check if `true` for effects after using a Consumable.
---@field skip_blind? true Check if `true` for effects after skipping a blind.
---@field skipped_blind? string Key of the blind that just got skipped
---@field skip_to? string Key of the new upcoming blind after a skip
---@field playing_card_added? true Check if `true` for effects after a playing card was added into the deck.
---@field card_added? true Check if `true` for effects after a non-playing card was added into the deck.
---@field check_enhancement? true Check if `true` for applying quantum enhancements.
---@field post_trigger? true Check if `true` for effects after another Joker is triggered.
---@field modify_scoring_hand? true Check if `true` for modifying the scoring hand.
---@field ending_booster? true Check if `true` for effects after a Booster Pack ends.
---@field starting_shop? true Check if `true` for effects when the shop is first opened.
---@field blind_disabled? true Check if `true` for effects when the blind is disabled.
---@field blind_defeated? true Check if `true` for effects when the blind is defeated.
---@field press_play? true Check if `true` for effects when the Play button is pressed.
---@field debuff_card? Card|table The card being checked for if it should be debuffed.
---@field ignore_debuff? true Sets if `self.debuff` checks are ignored.
---@field debuff_hand? true Check if `true` for calculating if the played hand should be debuffed.
---@field check? true `true` when the blind is being checked for if it debuffs the played hand.
---@field stay_flipped? true Check if `true` for effects when a card is being drawn.
---@field to_area? CardArea|PlayAreas|table CardArea the card is being drawn to.
---@field from_area? CardArea|PlayAreas|table CardArea the card is being drawn from.
---@field modify_hand? true Check if `true` for modifying the chips and mult of the played hand.
---@field drawing_cards? true `true` when cards are being drawn
---@field amount? number Used for in some contexts to specify a numerical amount.
---@field initial? number Used in some contexts to specify the original value of a changing number.
---@field evaluate_poker_hand? integer Check if `true` for modifying the name, display name or contained poker hands when evaluating a hand.
---@field display_name? PokerHands|'Royal Flush'|string Display name of the scoring poker hand.
---@field mod_probability? true Check if `true` for effects that make additive or multiplicative modifications to probabilities.
---@field fix_probability? true Check if `true` for effects that set probabilities.
---@field pseudorandom_result? true Check if `true` for effects when a probability is rolled.
---@field numerator? number Current numerator for probabilty.
---@field denominator? number Current denominator for probabilty.
---@field trigger_obj? table Current object for probability. Not guaranteed to be a Card object.
---@field identifier? string Identifies the source of the probability roll.
---@field from_roll? true `true` when a roll is made (as opposed to getting the values to display).
---@field result? boolean Result of the probability roll.
---@field initial_scoring_step? true Check if `true` for scoring effects before cards are scored.
---@field joker_type_destroyed? true Check if `true` for effects when a non-playing card is destroyed.
---@field check_eternal? true Check if `true` for applying the eternal effect without the sticker being applied.
---@field trigger? table Source for the check. Not guaranteed to be a Card object.
---@field tag_added? Tag|table Check for effects when a Tag is added.
---@field tag_triggered? Tag|table Check for effects when a Tag is triggered.
---@field prevent_tag_trigger? Tag|table Check to prevent a Tag for being triggered.
---@field change_rank? true Check for effects when a card's rank changes.
---@field change_suit? true Check for effects when a card's suit changes.
---@field new_rank? number ID of the new rank the card changed to.
---@field old_rank? number ID of the old rank the card changed from.
---@field rank_increase? boolean `true` if rank increased.
---@field new_suit? Suits|string New suit the card changed to.
---@field old_suit? Suits|string Old suit the card changed from.
---@field round_eval? true Check if `true` for effects during round evaluation (cashout screen).
---@field money_altered? true Check if `true` for effects when the amount of money the player has changes.
---@field from_shop? true Check if `true` if money changed during the shop.
---@field from_consumeable? true Check if `true` if money changed by a consumable.
---@field from_scoring? true Check if `true` if money changed during scoring.
---@field from_cashout? true Check if `true` if money changed from cashing out.
---@field modify_ante? number The amount the ante changes by, check for effects before the ante changes.
---@field ante_change? true Check if `true` for effects when the ante changes.
---@field ante_end? true Check if `true` for when the ante change is for reaching the end of the ante.
---@field setting_ability? true Check if `true` for effects after a card has had it's ability set.
---@field old? string Key of the old center after a card's ability is set.
---@field new? string Key of the new center after a card's ability is set.
---@field unchanged? boolean `true` if the key of the old center is the same as the new one after a card's ability is set.
---@field create_shop_card? true Check if `true` for when the shop is creating a card.
---@field set? string Set of the card the shop is creating.
---@field modify_shop_card? true Check if `true` for modifying a card in the shop after its creation.
---@field create_booster_card? true Check if `true` for when a booster is creating a card.
---@field modify_booster_card? true Check if `true` for modifying a card in a booster after its creation.
---@field booster? Card|table Booster object.
---@field index? integer Index of the card to be created by a booster.
---@field poker_hand_changed? boolean `true` if a poker hand's values are being altered.
---@field old_level? integer Level of the poker hand before the alteration, if it was changed.
---@field new_level? integer Level of the poker hand after the alteration, if it was changed.
---@field old_parameters? table<'chips'|'mult'|string, number> Altered scoring parameters of the poker hand before the alteration.
---@field new_parameters? table<'chips'|'mult'|string, number> Altered scoring parameters of the poker hand after the alteration.
---@field modify_final_cashout? true Check if `true` for modifying the amount of money at the end of cashout.
---@field scaling_card? true Check if `true` for reacting to a card's values being scaled.
---@field resetting_card? true Check if `true` for reacting to a card's values being reset.
---@field ref_table? table Used in scaling/resetting contexts as the table containing the affected value.
---@field ref_value? string Used in scaling/resetting contexts as the key of the affected value.
---@field value? number Used in scaling context as the current (unscaled) affected value.
---@field initial_value? number Used in resetting context as the initial affected value.
---@field scalar_table? table Used in scaling context as the table containing the scalar value.
---@field scalar_value? string Used in scaling context as the key of the scalar value.
---@field scalar? number Used in scaling context as the current scalar value.
---@field scalar_factor? number Used in scaling context as the scaling operation's scalar factor.
---@field reset_value? number Used in resetting context as the target value after the reset.
---@field operation? '+'|'X'|'-'|string|fun(ref_table:table, ref_value:string, initial:number, change:number)|fun(ref_table:table, ref_value:string, initial:number, reset:number) Used in scaling/resetting context, indicates the operation that will be performed to set the newly scaled value.
---@field block_overrides? {value:boolean?, scalar:boolean?, message:boolean?}|table Used in scaling/resetting contexts. Set keys cannot by overridden by returned effects.
---@field scaling_message? table Used in scaling context as message that will be displayed when the operation has been performed.
---@field reset_message? table Used in resetting context as message that will be displayed when the operation has been performed.
---@field no_message? true Used in scaling/resetting contexts. If `true`, no message will be displayed when the operation has been performed.
---@field drawing_to_play_area? true Check if `true` for effects before cards are moved to the play area for scoring.

--- Util Functions

---@param ... table<integer, any>
---@return table
---Flattens given arrays into one, then adds elements from each table to a new one. Skips duplicates.
function SMODS.merge_lists(...) end

--- A table of SMODS feature that mods can choose to enable.
---@class SMODS.optional_features: table
---@field quantum_enhancements? boolean Enables "Quantum Enhancement" contexts. Cards can count as having multiple enhancements at once.
---@field retrigger_joker? boolean Enables "Joker Retrigger" contexts. Jokers can be retriggered by other jokers or effects.
---@field post_trigger? boolean Enables "Post Trigger" contexts. Allows calculating effects after a Joker has been calculated.
---@field object_weights? boolean Enables individual weights for object polling. 
---@field cardareas? SMODS.optional_features.cardareas Enables additional CardArea calculation.

---@class SMODS.optional_features.cardareas: table
---@field deck? boolean Enables "Deck Calculation". Decks are included in calculation.
---@field discard? boolean Enables "Discard Calculation". Discarded cards are included in calculation.

---@type SMODS.optional_features
SMODS.optional_features = { cardareas = {} }

--- Inserts all SMODS features enabled by loaded mods into `SMODS.optional_features`.
function SMODS.get_optional_features() end

---@param context CalcContext|table
---@param return_table? table
---@return table? # Will use `return_table` over returning if provided.
--- Used to calculate contexts across `G.jokers`, `scoring_hand` (if present), `G.play` and `G.GAME.selected_back`.
--- Hook this function to add different areas to MOST calculations
function SMODS.calculate_context(context, return_table) end

---@alias CardAreaTypes
---| 'joker'
---| 'playing_cards'
---| 'individual'

---@param _type CardAreaTypes|string Type of CardAreas to check
---@param context CalcContext
---@param return_table? table
---@param args? table
---@return table
--- Calculates effects on cards across multiple cardareas based on provided `_type`.
function SMODS.calculate_card_areas(_type, context, return_table, args) end

---@param card Card|table
---@param context CalcContext|table
--- Scores the provided `card`.
function SMODS.score_card(card, context) end

---@param context CalcContext|table
---@param scoring_hand? Card[]|table[]
--- Handles calculating the scoring hand. Defaults to `context.cardarea.cards` if `scoring_hand` is not provided.
function SMODS.calculate_main_scoring(context, scoring_hand) end

---@param context CalcContext|table
--- Handles calculating end of round effects.
function SMODS.calculate_end_of_round_effects(context) end

---@param context CalcContext|table
---@param cards_destroyed Card[]|table[]
---@param scoring_hand Card[]|table[]
--- Handles calculating whether to destroy cards. Adds the destroyed cards to `cards_destroyed`.
function SMODS.calculate_destroying_cards(context, cards_destroyed, scoring_hand) end

---@param effect table
---@param scored_card Card|table
---@param key string
---@param amount number|boolean
---@param from_edition? boolean
---@return boolean|table?
--- This function handles the calculation of each effect returned to evaluate play.
--- Can easily be hooked to add more calculation effects ala Talisman
function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition) end

---@param effect table
---@param scored_card Card|table
---@param from_edition? boolean
---@return table
--- Handles calculating effects on provided `scored_card`.
function SMODS.calculate_effect(effect, scored_card, from_edition, pre_jokers) end

---@param effect_table table
---@param key string
---@param card Card|table
---@param ret table
--- Internal helper for SMODS.calculate_effect.
--- Calculate one key of an effect table returned from eval_card.
function SMODS.calculate_effect_table_key(effect_table, key, card, ret) end

---@param effects table
---@param card Card|table
---@return table
--- Used to calculate a table of effects generated in evaluate_play
function SMODS.trigger_effects(effects, card) end

---@param card Card|table
---@param context CalcContext|table
---@param _ret table
---@return number[]
--- Calculate retriggers on provided `card`.
function SMODS.calculate_retriggers(card, context, _ret) end

---@param card Card|table
---@param context CalcContext|table
---@param reps table[]
---@return table[] reps
function SMODS.calculate_repetitions(card, context, reps) end

---@param copier Card|table
---@param copied_card? Card|table
---@param context CalcContext|table
---@return table?
--- Helper function to copy the ability of another joker. Useful for implementing Blueprint-like jokers.
function SMODS.blueprint_effect(copier, copied_card, context) end

---@type string?
--- Internal global variable for smart_level_up_hand
--- Holds the currently displayed hand type,
--- if it hasn't had mult/chips added
SMODS.displayed_hand = nil

---@type boolean?
--- Internal global variable for smart_level_up_hand
--- True if scoring is ongoing (chips/mult/etc. are being displayed on the left)
SMODS.displaying_scoring = nil

---@param card? Card|table
---@param hand PokerHands|string
---@param instant boolean
---@param amount? number
-- Internal function left around for back compat. Replaced by `SMODS.upgrade_poker_hands`.
function SMODS.smart_level_up_hand(card, hand, instant, amount) end

---@param _type CardAreaTypes|string
---@param _context string
---@return CardArea[]|table[]
--- Returns table of CardAreas.
function SMODS.get_card_areas(_type, _context) end

---@param card Card|table
---@param extra_only? boolean Return table will not have the card's actual enhancement.
---@return table<Enhancements|string, true> enhancements
--- Returns table of enhancements the provided `card` has.
function SMODS.get_enhancements(card, extra_only) end

---@param card Card|table
---@param key Enhancements|string
---@return boolean
--- Checks if this card a specific enhancement.
function SMODS.has_enhancement(card, key) end

---@param card Card|table
---@param effects table
---@param context CalcContext|table
--- Calculates quantum Enhancements. Require `SMODS.optional_features.quantum_enhancements` to be `true`.
function SMODS.calculate_quantum_enhancements(card, effects, context) end

---@param card Card|table
---@param key string
--- Check if the card has an enhancement, edition, seal or sticker with the given property.
function SMODS.has_playing_card_property(card, key) end

---@param card Card|table
---@return boolean?
--- Check if the card should shatter.
function SMODS.shatters(card) end

---@param card Card|table
---@return boolean?
--- Checks if the card counts as having no suit.
function SMODS.has_no_suit(card) end

---@param card Card|table
---@return boolean?
--- Checks if the card counts as having all suits.
function SMODS.has_any_suit(card) end

---@param card Card|table
---@return boolean?
--- Checks if the card counts as having no rank.
function SMODS.has_no_rank(card) end

---@param card Card|table
---@return boolean?
--- Checks if the card should score.
function SMODS.always_scores(card) end

---@param card Card|table
--- Checks if the card should not score.
function SMODS.never_scores(card) end

---@param card Card|table
---@param scoring_hand Card[]|table[]
---@return true?
--- Returns `true` if provided card is inside the scoring hand.
function SMODS.in_scoring(card, scoring_hand) end

---@nodiscard
---@param path string Path to the file (excluding `mod.path`)
---@param id? string Key to Mod ID. Default to `SMODS.current_mod` if not provided.
---@param aliases? string|string[] A sequence of alternative buffer names that will be used to patch the file.
---@return function|nil
---@return nil|string err
--- Loads the lua/json file from provided path.
function SMODS.load_file(path, id, aliases) end

---@class LoadFolderConfig
---@field order? "files_first"|"folders_first"|"lexicographic"|"files_only"|"custom" Order used for loading files in the folder. Defaults to lexicographic.
---@field files? LoadFolderFilesEntry[] Specify a custom sequence of files and folders to load. Each entry must specify a `path` and can additionally use all allowed config options. `order` is forced to `"custom"` if this option is set. Each specified folder automatically excludes other entries that are inside of it.
---@field catch_errors? true If set to `true`, errors are reflected in the returned table in the format `{failed = true, error = error_message}`. Otherwise, errors propagate to the caller, aborting the loading of other files. This flag extends to custom `files` entries. 
---@field reverse? boolean If `true`, reverses loading order of the files. This means non-custom loading orders are performed in reverse alphabetical order instead of alphabetical order. For custom traversal, the last specified entry is loaded first. This flag extends to custom `files` entries unless they specify it as `false`.
---@field exclude? string[]|table<string,boolean> A map of paths to exclude from loading.
---@field aliases? string[] A sequence of alternative buffer names that will be used to patch files.

---@class LoadFolderFilesEntry: LoadFolderConfig
---@field path string The path of the file or folder to load for this entry.
---@field invalid? true Internal flag, indicates this entry has been found to be invalid

---@nodiscard
---@param path string Path to the folder (excluding `mod.path`)
---@param config? string|LoadFolderConfig|LoadFolderFilesEntry A table specifying configuration for this loading task, or a file path (excluding `mod.path`) to a Lua or JSON file containing this configuration.
---@param id? string Key to Mod ID. Default to `SMODS.current_mod` if not provided.
---@param seen_paths? table Keeps track of already visited directories internally.
---@return function|nil
---@return nil|string err
function SMODS.load_folder(path, config, id, seen_paths) end

---@param table table
---@return string
--- Shallow inspect a table.
function inspect(table) end

---@param table table
---@param indent? number
---@param depth? number Cap depth of 5
---@return string
--- Deep inspect a table.
function inspectDepth(table, indent, depth) end

---@param func function
---@return string
--- Inspect a function.
function inspectFunction(func) end

--- Handles saving discovery and unlocks.
function SMODS.SAVE_UNLOCKS() end

---@param ref_table table
---@param ref_value string
---@param loc_txt table|string
---@param key? string Key to the value within `loc_txt`.
--- Injects `loc_txt` into `G.localization`.
function SMODS.process_loc_text(ref_table, ref_value, loc_txt, key) end

---@param path string
--- This method is deprecated. Use SMODS.load_mod_localization instead.
--- Handles injecting localization files.
function SMODS.handle_loc_file(path, mod_id) end

---@param path string The top level path of the mod that localization should be loaded from.
---@param mod_id string The ID of the mod localization strings are being loaded for.
---@param depth number Recursive calling depth. This function is called recursively to load localization files located in subfolders of a mod's localization folder up to four folders deep.
--- Handles injecting a mod's localization files.
function SMODS.load_mod_localization(path, mod_id, depth) end

---@param pool table[]
---@param center metatable
---@param replace boolean?
--- Injects an object into provided pool.
function SMODS.insert_pool(pool, center, replace) end

---@param pool table
---@param key string
--- Removes an object from the provided pool.
function SMODS.remove_pool(pool, key) end

--- Juices up blind.
function SMODS.juice_up_blind() end

--- Change a card's suit, rank, or both.
--- Accepts keys for both objects instead of needing to build a card key yourself.
--- It is recommended to wrap this function in `assert` to prevent unnoticed errors.
---@nodiscard
---@param card Card|table
---@param suit? Suits|string Key to the suit.
---@param rank? Ranks|string Key to the rank.
---@param manual_sprites? boolean Set to true to not update the front sprite
---@return Card|table? cardOrErr If successful the card. If it failed `nil`.
---@return string? msg If it failed, a message describing what went wrong.
function SMODS.change_base(card, suit, rank, manual_sprites) end

--- Modify a card's rank by the specified amount.
--- Increase rank if amount is positive, decrease rank if negative.
--- It is recommended to wrap this function in `assert` to prevent unnoticed errors.
---@nodiscard
---@param card Card|table
---@param amount number
---@param manual_sprites? boolean Set to true to not update the front sprite
---@return Card|table? cardOrErr If successful the card. If it failed `nil`.
---@return string? msg If it failed, a message describing what went wrong.
function SMODS.modify_rank(card, amount, manual_sprites) end

---@param key string
---@param count_debuffed? true
---@return Card[]|table[]
--- Returns all cards matching provided `key`.
function SMODS.find_card(key, count_debuffed) end

---@alias CreateCardSets
---| 'Base' # Playing Cards without enhancements.
---| 'Enhanced' # Playing Cards with enhancements.
---| 'Playing Card' # Playing Cards with a random chance for enhancements.
---| 'Joker'
---| 'Tarot'
---| 'Planet'
---| 'Tarot_Planet' # Random pick between Tarot and Planet.
---| 'Spectral'
---| 'Consumeables' # Random pick between any consumable type.
---| 'Booster'
---| 'Voucher'

---@class CreateCard
---@field set? CreateCardSets|string Set of the card.
---@field area? CardArea|table CardArea to emplace this card to.
---@field legendary? boolean Pools legendary cards, if applicable.
---@field rarity? Rarities|number|string Only spawns cards with provided rarity, if applicable.
---@field skip_materialize? boolean Skips materialization animations.
---@field soulable? boolean Card could be replace by a legendary version, if applicable.
---@field key? string Created card is forced to have a center matching this key.
---@field key_append? string Appends this string to seeds.
---@field discover? boolean Discovers the card when created.
---@field bypass_discovery_center? boolean Creates the card's proper sprites and UI even if it hasn't been discovered.
---@field no_edition? boolean Ignore natural edition application.
---@field edition? Editions|string Apply this edition.
---@field enhancement? Enhancements|string Apply this enhancement.
---@field seal? Seals|string Apply this seal.
---@field stickers? Stickers[]|string[] Apply all stickers in this array.
---@field force_stickers? true|Stickers[]|string[] Forces the application of all stickers in this array that are also in stickers.
---@field allow_duplicates? boolean Allows duplicated cards to be created, even without Showman.
---@field rank? Ranks|string|integer Rank of the playing card.
---@field suit? Suits|string Suit of the playing card.
---@field front? string|false Front of the playing card. Ignores rank and suit.
---@field enhanced_poll? number Chance to pick 'Base' over 'Enhanced' with set 'Playing Card'.
---@field silent? true|{edition?:true, seal?:true} Applies edition and/or seal silently
---@field immediate? true|{edition?:true, seal?:true} Applies edition and/or seal immediately
---@field attributes? string[] Creates a card with these attributes. All other arguments will be passed to SMODS.poll_object
---@field scale? {w?:number, h?:number} Creates a card scaled by these width and height multipliers (each defaults to 1)

---@param t CreateCard|table
---@return Card|table
--- Creates a card.
function SMODS.create_card(t) end

---@param t CreateCard|table
---@return Card|table
--- Adds + creates a card into provided `area`.
function SMODS.add_card(t) end

---@param card Card|table
---@param debuff boolean|"reset"|'prevent_debuff'?
---@param source string?
---@param delay boolean? If the application of the shader should be delayed
--- Sets a flag that debuffs (or prevents debuff on) provided `card`.
function SMODS.debuff_card(card, debuff, source, delay) end

---@param card Card|table
--- Recalculate card debuffs.
function SMODS.recalc_debuff(card) end

--- Restarts the game.
function SMODS.restart_game() end

---@param obj SMODS.GameObject|table
---@param badges table[]
--- Adds the mod badge into the `badges` of the provided `obj` description UIBox.
function SMODS.create_mod_badges(obj, badges) end

--- Creates a localization dump.
function SMODS.create_loc_dump() end

---@param t table
---@param indent? string
---@return string
--- Serializes an input table in valid Lua syntax
--- Keys must be of type number or string
--- Values must be of type number, boolean, string or table
function serialize(t, indent) end

---@param s string
---@return string
--- Serializes provided string.
function serialize_string(s) end

---@param t table
---@return table
--- Return a shallow copy of table `t`.
function SMODS.shallow_copy(t) end

---@param t? false|table
---@param defaults? false|table
---@return false|table?
--- Starting with `t`, insert any key-value pairs from `defaults` that don't already
--- exist in `t` into `t`. Modifies `t`.
--- Returns `t`, the result of the merge.
---
--- `nil` inputs count as {}; `false` inputs count as a table where
--- every possible key maps to `false`. Therefore,
--- * `t == nil` is weak and falls back to `defaults`
--- * `t == false` explicitly ignores `defaults`
--- (This function might not return a table, due to the above)
function SMODS.merge_defaults(t, defaults) end

---@param num number
---@param precision number
---@return number
--- Rounds provided `num`.
function round_number(num, precision) end

---@param value number|string
---@return string
--- Format provided `value`
function format_ui_value(value) end

---@param ante number
---@return number
--- Returns the blind amount.
function SMODS.get_blind_amount(ante) end

--- Converts save data for a single vanilla object.
---@param entry {count?:number,[("wins"|"losses")]?: table<number,number>, [("wins_by_key"|"losses_by_key")]?:table<string,number>}|table A deck/joker usage entry.
---@return table
function convert_usage_entry(entry) end

--- Converts save data for vanilla objects.
function convert_save_data() end

---@param id string
---@return Mod[]|table[]
--- Returns table representing mods either matching provided `id` or can provide that mod.
function SMODS.find_mod(id) end

---@param tbl table
---@param val any
---@param mode? ("index"|"i")|("value"|"v") Sets if the value is compared with the indexes or values of the table.
---@param immediate? boolean
---@return table
--- Searches for `val` anywhere deep in `tbl`. Return a table of finds, or the first found if args.immediate is provided.
function SMODS.deepfind(tbl, val, mode, immediate) end

--- Enables debugging Joker calculations.
function SMODS.debug_calculation() end

---@param card Card|table
---@param pack SMODS.Booster|table
---@return boolean|string, boolean?
--- Controls if the card should be selectable from a Booster Pack.
--- Additionally returns `true` as a second value if it can also be used.
function Card.selectable_from_pack(card, pack) end

---@param card Card|table
---@param pack SMODS.Booster|table
---@return string|{[string]: string}, boolean?
--- Controls the area a card should be after selection from a Booster Pack.
--- Additionally returns `true` as a second value if it can also be used.
function SMODS.card_select_area(card, pack) end

---@param pool (string|"UNAVAILABLE")[]
---@return number
--- Returns size of the provided pool (excluding `"UNAVAILABLE"`).
function SMODS.size_of_pool(pool) end

---@param vouchers {[number]: table, spawn: table<string, true>}?
---@return {[number]: table, spawn: table<string, true>} vouchers
--- Returns the next vouchers to spawn.
function SMODS.get_next_vouchers(vouchers) end

---@param key string
---@return Card|table voucher
--- Adds a Voucher with matching `key` to the shop.
--- If dont_save is true the Voucher will not return in the next shop
function SMODS.add_voucher_to_shop(key, dont_save) end

---@param mod number
--- Modifies the Voucher shop limit by `mod`.
function SMODS.change_voucher_limit(mod) end

---@param key string
---@return Card|table booster
--- Adds a Booster Pack with matching `key` to the shop.
function SMODS.add_booster_to_shop(key) end

---@param mod number
--- Modifies the Booster Pack shop limit by `mod`.
function SMODS.change_booster_limit(mod) end

---@param mod number
--- Modifies the current amount of free shop rerolls by `mod`.
function SMODS.change_free_rerolls(mod) end

---@param mod number
--- Modifies the amount of cards you are allowed to play by `mod`.
function SMODS.change_play_limit(mod) end

---@param mod number
--- Modifies the amount of cards you are allowed to discard by `mod`.
function SMODS.change_discard_limit(mod) end

---@param message string
---@param logger? string
--- Prints to the console at "DEBUG" level
function sendDebugMessage(message, logger) end

---@param message string
---@param logger? string
--- Prints to the console at "INFO" level
function sendInfoMessage(message, logger) end

---@param message string
---@param logger? string
--- Prints to the console at "WARN" level
function sendWarnMessage(message, logger) end

---@param message string
---@param logger? string
--- Prints to the console at "ERROR" level
function sendErrorMessage(message, logger) end

---@param message string
---@param logger? string
--- Prints to the console at "FATAL" level
function sendFatalMessage(message, logger) end

---@param level string
---@param logger string
---@param message string
--- Sends the provided `message` to debug console.
function sendMessageToConsole(level, logger, message) end

---@param val number
---@return string
--- Returns a signed `val` by
--- prefixing with "+" if positive
function SMODS.signed(val) end

---@param val number
---@return string
--- Returns string representing "$"`val`.
--- If `val` is negative, correctly adds "-" before "$".
function SMODS.signed_dollars(val) end

---@param base number
---@param perma number
---@return number
--- Returns result of multiplying `base` and `perma + 1`.
--- Reproduces weird vanilla behavior of using 0 for no/negative x_mult.
function SMODS.multiplicative_stacking(base, perma) end

---@param card Card|table
---@param suit Suits|string
---@return boolean
--- Checks if the suit can be smeared (e.x. Smeared Joker).
function SMODS.smeared_check(card, suit) end

---@param hand Card[]|table[]
---@param suit Suits|string
---@return boolean
--- Checks if the provided `hand` meets the conditions to trigger Seeing Double.
function SMODS.seeing_double_check(hand, suit) end

---@param ctrl string|table
---@param vars table[]
---@return table?
--- Given a `ctrl` string that represents a hex code, a numeric index in `vars` or a valid loc_colour, returns the colour table corresponding to `ctrl`. Given a `ctrl` table, treats `ctrl.c` as the string value of `ctrl`.
function SMODS.get_loc_colour(ctrl, vars) end

---@param lines table
---@param args table
---@return table
--- Handles localization description boxes.
function SMODS.localize_box(lines, args) end

---@param multi_box table
---@return table multi_boxes
--- Returns all description boxes within `multi_box`.
function SMODS.get_multi_boxes(multi_box) end

---@param card Card
---@return boolean is_playing_card
-- Checks and returns whether a card is a playing card.
function SMODS.is_playing_card(card) end

---@param card Card 
---@param args? {silent?: boolean, no_juice?: boolean} 
---@return boolean success
-- Pinches and :removes() a card. (context.joker_type_destroyed is calculated, and may prevent destruction)
function SMODS.pinch_and_remove(card, args) end

---@param cards Card|Card[]
---@param args? {bypass_eternal?: boolean, immediate?: boolean, pinch_anim?: boolean, colours?: table<integer, table>[], silent?: boolean, delay?: number, destroy_func?: fun(card: Card, args: table), skip_calc?: boolean}
---@param ... ... Old signature arguments in the above order, up to and including colours
---@return Card[] destroy_queued
--- Destroys the cards passed to the function, handling calculation events that need to happen.
--- Returns list of cards queued for destruction
function SMODS.destroy_cards(cards, args, ...) end

---@param hand_space number
--- Used to draw cards to hand outside of the normal card draw
--- Allows context.drawing_cards to function
function SMODS.draw_cards(hand_space) end

---@param ... table<integer, any>
---@return table
---Flattens given calculation returns into one, utilising `extra` tables.
function SMODS.merge_effects(...) end

---@param trigger_obj? Card|table
---@param base_numerator number
---@param base_denominator number
---@param identifier? string optional seed key for associating results in loc_vars with in-game probability rolls
---@param from_roll? boolean
---@return number numerator
---@return number denominator
---@param no_mod boolean|nil optional boolean to bypass other probability modifying effects
--- Returns a *`numerator` in `denominator`* listed probability opportunely modified by in-game effects
--- starting from a *`base_numerator` in `base_denominator`* probability.
---
--- Can be hooked for more complex probability behaviour. `trigger_obj` is optionally the object that queues the probability.
function SMODS.get_probability_vars(trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod) end

---@param trigger_obj? Card|table
---@param seed string|number
---@param base_numerator number
---@param base_denominator number
---@param identifier? string
---@param no_mod boolean|nil optional boolean to bypass other probability modifying effects
---@return boolean
--- Sets the seed to `seed` and runs a *`base_numerator` in `base_denominator`* listed probability check.
--- Returns `true` if the probability succeeds. You do not need to multiply `base_numerator` by `G.GAME.probabilities.normal`.
---
--- Can be hooked to run code when a listed probability succeeds and/or fails. `trigger_obj` is optionally the object that queues the probability.
function SMODS.pseudorandom_probability(trigger_obj, seed, base_numerator, base_denominator, identifier, no_mod) end

---@param handname PokerHands|string
---@return boolean
---Checks if handname is visible in the poker hands menu.
function SMODS.is_poker_hand_visible(handname) end

---@param card Card|table
---@param trigger? Card|table
---@return boolean
--- Checks whether the card is eternal.
--- `trigger` is the card or effect that runs the check
function SMODS.is_eternal(card, trigger) end

---@param card Card|table
---@param args? table|{ref_table: table, ref_value: string, scalar_value: string?, scalar_table: table?, scalar_factor:number?, operation: '+'|'X'|'-'|string|fun(ref_table: table, ref_value: string, initial: number, change: number)?, block_overrides: {value: boolean?, scalar: boolean?, message: boolean?}?, scaling_message: table?, message_key: string?, message_colour: table?, message_delay: number?, no_message: boolean?}
---@return number, number
--- Tells Jokers that this card is scaling allowing for scaling detection.
--- Args must contain `ref_table` and `ref_value`. If `scalar_value` is not defined, it is automatically created.
--- It may also optionally contain `scalar_table`, used in place of `ref_table` for the `scalar_value`, and `operation` to designate the scaling operation, which defaults to `"+"`
--- Returns the final scaled value, and what it had been scaled by
function SMODS.scale_card(card, args) end

---@param card Card|table
---@param args? table|{ref_table: table, ref_value: string, reset_value: number, operation: fun(ref_table: table, ref_value: string, initial: number, reset: number)?, block_overrides: boolean?, reset_message: table?, message_key: string?, message_colour: table?, message_delay: number?, no_message: boolean?}
--- Tells Jokers that this card is resetting allowing for resetting detection
--- Args must contain `ref_table`, `ref_value`, and `reset_value`. It may optionally contain an `operation` function to define the behavior of resetting
function SMODS.reset_card(card, args) end

---@param prototype_obj SMODS.GameObject|table
---@param args table?
---@return boolean?, table?
--- Checks whether an object should be added to the pool.
--- i.e. the in_pool method doesn't exist or it returns `true`
function SMODS.add_to_pool(prototype_obj, args) end

---@param prototype_obj SMODS.GameObject|table
---@param args table?
---@return boolean?, table?
--- Checks whether an object should be hidden from the collection.
--- i.e. the no_collection method doesn't exist or it returns `false`
function SMODS.hide_from_collection(prototype_obj, args) end

---@param context CalcContext|table The context being pushed
---@param func string|nil The function/file from which the call originates
--- Pushes a context to the SMODS.context_stack. (Form: {context=context, count=[number of consecutive pushes]})
function SMODS.push_to_context_stack(context, func) end

---@param context CalcContext|table The context being popped
---@param func string|nil The function/file from which the call originates
--- Pop a context from the SMODS.context_stack. (Removes 1 from .count)
function SMODS.pop_from_context_stack(context, func) end

---@param stack_index integer? Optionally the index of the context in the SMODS.context_stack from which to return the latest evaluee. -1 for previous context.
--- Returns the latest evaluee of the context at stack_index in the SMODS.context_stack
function SMODS.get_context_evaluee(stack_index) end

---@param previous_context boolean? Whether or not to check the current context's previous evaluee, skipped if this is true.
--- Returns the previous evaluee, first checking the current SMODS.context_stack entry's previous evaluee and then checking the previous entry's latest evaluee.
function SMODS.get_previous_evaluee(previous_context) end

---@return CalcContext|table|nil
--- Returns the second to last context from the SMODS.context_stack.
--- Useful for Seals/Enhancements determining whether a playing card was being individually evaluated,
--- when a Joker called (e.g.) SMODS.pseudorandom_probability().
function SMODS.get_previous_context() end

---@param context CalcContext|table The context to be updated
---@param flags table The flags with which to update it (e.g. flags.numerator, flags.denominator, etc.)
function SMODS.update_context_flags(context, flags) end

---@param context CalcContext|table The context checked
---@return string|false
--- Either returns a getter context identifier string
--- (e.g. "enhancement" for context.check_enhancement)
--- or false if the [context] isn't a getter context.
function SMODS.is_getter_context(context) end

---@param context CalcContext|table The context checked
---@return boolean
-- Returns whether or not the given context can retrigger (by checking SMODS.CONTEXT_RETRIGGER_BLACKLIST)
function SMODS.can_context_retrigger(context) end

---@param context CalcContext|table The context checked
---@return boolean
--- Returns whether or not the given context can post_trigger (by checking SMODS.CONTEXT_POST_TRIGGER_BLACKLIST)
function SMODS.can_context_post_trigger(context) end

---@param eval_object SMODS.GameObject|table The object that will be evaluated next if this returns false
---@return boolean
--- This functions checks whether a previous getter context of the same type
--- as the current context (last SMODS.context_stack context) has caused the
--- [eval_object] to incite any getter context, if yes returns false,
--- skipping the evaluation of the object and preventing an infinite loop.
function SMODS.check_looping_context(eval_object) end

---@param atlas_key string The key of the atlas
--- This function gets an atlas from G.ASSET_ATLAS or G.ANIMATION_ATLAS
function SMODS.get_atlas(atlas_key) end

---@param atlas_key string The key of the atlas
--- This function returns the Sprite or the AnimatedSprite class depending on the atlas type
function SMODS.get_atlas_sprite_class(atlas_key) end

---@param X number X position
---@param Y number Y position
---@param W number Width scale
---@param H number Height scale
---@param atlas SMODS.Atlas|table|string Atlas for the sprite. It can be the atlas' key.
---@param pos? {x?: integer, y?: integer, v: number} Position of the sprite in the atlas
---@param sprite_args? table
---@return Sprite|AnimatedSprite|table
--- This function creates a Sprite or AnimatedSprite depending on the atlas passed
function SMODS.create_sprite(X, Y, W, H, atlas, pos, sprite_args) end

---@param key string The key or name of the Blind to check
---@param ignore_disabled? boolean Whether to ignore the Blind being disabled
function SMODS.is_active_blind(key, ignore_disabled) end

---Check if `challenge` is unlocked.
---@param challenge string|SMODS.Challenge
---@param k? number Index of challenge in G.CHALLENGES. Only relevant for challenges defined outside SMODS
---@return boolean
function SMODS.challenge_is_unlocked(challenge, k) end

---@param args table|{hands?: table, parameters?: table, level_up?: number|boolean, func?: fun(base: number, hand: string, param: string, level_up?: number|boolean), instant?: boolean, StatusText?: boolean|string|table|fun(hand: string, parameter: string)}
--- This functions handles upgrading poker hands in more complex ways. You can define
--- a custom `func` to modify the values in specific ways. `hands` and `parameters` can
--- be limited to specific ones, or default to using all of `G.GAME.hands` and `SMODS.Scoring_Parameters`.
--- Use `level_up` to control whether the level of the hand is upgraded.
--- Use `StatusText` to control the text that appears when a parameter is upgraded, it can be:
--- a string, which changes the displayed text, a boolean, which disables StatusText when set to `false`,
--- a table, which defines the `attention_text` function settings, or a function that takes the key of
--- the hand and scoring parameter being upgraded as arguments and returns a boolean, string or table
function SMODS.upgrade_poker_hands(args) end

---Returns the text colour for the card type's badge or nil if none
---@param type string?
---@param center SMODS.Center|table?
---@param card Card|table?
---@return table?
function SMODS.get_card_type_text_colour(type, center, card) end

---Returns the text colour for the badge of an object with this key or nil if none
---@param key string
---@return table?
function SMODS.get_badge_text_colour(key) end

--- Gets a list of shaders to apply to a UI element.
--- @param node Node
--- @param shader UIShaderDeclaration
--- @param send table?
--- @return UINode.shader_config[] | boolean[]
function SMODS.resolve_ui_shaders(node, shader, send) end

--- Sets the shader for a UI element. If no arguments provided, resets the current shader.
--- @param element UIElement|DynaText
--- @param input_args table?
function SMODS.set_ui_element_shader(element, input_args) end

---Modifies current scored chips
---@param mod_score Score_Mod_Parameter Score modification parameter
function SMODS.mod_score(mod_score) end

---@class Score_Mod_Parameter
---@field add? number Add this number to score
---@field mult? number Multiply score by this number
---@field card? Card Card responsible for score modification action, crucial for score display to work properly
---@field effect? table Table of effects that were calculated
---@field from_edition? boolean 

---Modifies current blind size
---@param mod_blind_size Blind_Size_Mod_Parameter Blindcore modification parameter
function SMODS.mod_blind_size(mod_blind_size) end

---@class Blind_Size_Mod_Parameter
---@field add? number Add this number to blind size
---@field mult? number Multiply blind size by this number
---@field card? Card Card responsible for blind size modification action, crucial for blind size display to work properly
---@field effect? table Table of effects that were calculated
---@field from_edition? boolean

---@class CopyCardArgs
---@field new_card Card|table? Copies the card into `new_card` instead of creating a new card (like the Death tarot)
---@field card_scale number? Multiplier for the copy's scale
---@field playing_card integer|false? Sets the card's playing card value. If `false`, the value is not set. If no value is specified, it sets it to the next G.playing_card (only if `card` is a playing card)
---@field strip_edition boolean? Strips the edition from the copy
---@field no_add boolean? Skips adding the card to deck
---@field area CardArea|table? Adds the card to this area instead of the inferred one
---@field reset_sprite_states boolean? Whether to reset any StateSprite states of the card's children

---Copies a card
---@param card Card|table? Card to copy
---@param args CopyCardArgs?
---@return Card|table
function SMODS.copy_card(card, args) end

---Performs common operations for when a card would be added to the deck
---Such as calling `add_to_deck`, emplacing, adding a playing card to `G.playing_cards`, etc.
---@param card Card|table Card to add
---@param args {set: string?, area: CardArea|table?, playing_card: integer?}?
---@return Card|table
function SMODS.add_to_deck(card, args) end

-- Util function to render one card to a `.png` file, saved to `love.filesystem.getSaveDirectory()`
---@param card Card|table Card to save as an image
---@param scale number? Scale to render the card at (default = G.SETTINGS.GRAPHICS.texture_scaling)
---@param filename string? Name of the file (default = [center.key])
function SMODS.card_to_image(card, scale, filename) end

---Checks if a card counts as at least one suit that matches the provided suit shade
---@param card Card|table Card to check
---@param shade string Suit shade to check for
---@param bypass_debuff boolean? Whether to ignore the card's debuff status
---@return boolean
function Card.is_suit_shade(card, shade, bypass_debuff) end

---Process element passed via loc_vars' `vars.elements` table
---@param element? UINode | Node | table | nil | fun(): UINode | Node | table | nil
---@return UINode | nil
function SMODS.process_loc_element(element) end

--- Returns if the current ante would have a showdown boss blind.
---@return boolean
function SMODS.is_showdown_ante() end

--- Returns the default ability table for this center
---@param center SMODS.Center|table
---@param card? Card|table
---@param no_copy? boolean Skips copying the config values of the center
---@return table
SMODS.get_default_ability_vars = function(center, card, no_copy) end

---Returns the size of the table
---@param t table
---@return integer
function SMODS.table_size(t) end

---Splits a string into multiple lines based on its words
---@param _string string
---@param parts integer
---@return table
function SMODS.split_string(_string, parts) end

---Checks if the card should display its description even if debuffed
---@param conf {vars?: table, center?: SMODS.Center|table, card?: Card|table}
---@return boolean
function SMODS.should_use_debuffed_description(conf) end