; TEMPLATES

(deftemplate answer
   (slot question)
   (slot value))

(deftemplate current-question
   (slot id)
   (multislot options))

(deftemplate recommendation
   (slot game))

; START

(defrule ask-playing-with-children
   (not (answer (question playing-with-children)))
   (not (current-question))
   (not (recommendation))
   =>
   (assert (current-question (id playing-with-children) (options yes no))))

; DZIECI: YES

(defrule ask-younger-than-7
   (answer (question playing-with-children) (value yes))
   (not (answer (question younger-than-7)))
   (not (current-question))
   =>
   (assert (current-question (id younger-than-7) (options yes no))))

(defrule ask-crushing-defeat
   (answer (question younger-than-7) (value no))
   (not (answer (question crushing-defeat)))
   (not (current-question))
   =>
   (assert (current-question (id crushing-defeat) (options yes no))))

(defrule recommend-monopoly
   (answer (question crushing-defeat) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game monopoly))))

(defrule ask-portable
   (answer (question crushing-defeat) (value no))
   (not (answer (question portable)))
   (not (current-question))
   =>
   (assert (current-question (id portable) (options yes no))))

(defrule recommend-yahtzee
   (answer (question portable) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game yahtzee))))

(defrule ask-one-winner-or-team
   (answer (question portable) (value no))
   (not (answer (question one-winner-or-team)))
   (not (current-question))
   =>
   (assert (current-question (id one-winner-or-team) (options one team))))

(defrule recommend-small-world
   (answer (question one-winner-or-team) (value one))
   (not (recommendation))
   =>
   (assert (recommendation (game small-world))))

(defrule recommend-forbidden-island
   (answer (question one-winner-or-team) (value team))
   (not (recommendation))
   =>
   (assert (recommendation (game forbidden-island))))

(defrule ask-girly-girls-only
   (answer (question younger-than-7) (value yes))
   (not (answer (question girly-girls-only)))
   (not (current-question))
   =>
   (assert (current-question (id girly-girls-only) (options yes no))))

(defrule recommend-candy-land
   (answer (question girly-girls-only) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game candy-land))))

(defrule ask-real-rules-or-fun
   (answer (question girly-girls-only) (value no))
   (not (answer (question real-rules-or-fun)))
   (not (current-question))
   =>
   (assert (current-question (id real-rules-or-fun) (options fun rules))))

(defrule ask-rube-goldberg
   (answer (question real-rules-or-fun) (value fun))
   (not (answer (question rube-goldberg)))
   (not (current-question))
   =>
   (assert (current-question (id rube-goldberg) (options yes no))))

(defrule recommend-mouse-trap
   (answer (question rube-goldberg) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game mouse-trap))))

(defrule recommend-operation
   (answer (question rube-goldberg) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game operation))))

(defrule ask-fun-for-adults
   (answer (question real-rules-or-fun) (value rules))
   (not (answer (question fun-for-adults)))
   (not (current-question))
   =>
   (assert (current-question (id fun-for-adults) (options yes no))))

(defrule recommend-sorry
   (answer (question fun-for-adults) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game sorry))))

(defrule recommend-life
   (answer (question fun-for-adults) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game life))))

; DZIECI: NO -> PONAD 2 GODZINY

(defrule ask-more-than-two-hours
   (answer (question playing-with-children) (value no))
   (not (answer (question more-than-two-hours)))
   (not (current-question))
   =>
   (assert (current-question (id more-than-two-hours) (options yes no))))

(defrule ask-hardest-rules-ever
   (answer (question more-than-two-hours) (value yes))
   (not (answer (question hardest-rules-ever)))
   (not (current-question))
   =>
   (assert (current-question (id hardest-rules-ever) (options yes no))))

(defrule recommend-axis-and-allies
   (answer (question hardest-rules-ever) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game axis-and-allies))))

(defrule ask-all-players-until-end
   (answer (question hardest-rules-ever) (value no))
   (not (answer (question all-players-until-end)))
   (not (current-question))
   =>
   (assert (current-question (id all-players-until-end) (options yes no))))

(defrule recommend-le-havre
   (answer (question all-players-until-end) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game le-havre))))

(defrule ask-dice-or-strategy
   (answer (question all-players-until-end) (value no))
   (not (answer (question dice-or-strategy)))
   (not (current-question))
   =>
   (assert (current-question (id dice-or-strategy) (options dice strat))))

(defrule recommend-game-of-thrones
   (answer (question dice-or-strategy) (value strat))
   (not (recommendation))
   =>
   (assert (recommendation (game game-of-thrones))))

(defrule recommend-risk
   (answer (question dice-or-strategy) (value dice))
   (not (recommendation))
   =>
   (assert (recommendation (game risk))))

; HUGE NERD

(defrule ask-huge-nerd
   (answer (question more-than-two-hours) (value no))
   (not (answer (question huge-nerd)))
   (not (current-question))
   =>
   (assert (current-question (id huge-nerd) (options yes no))))

(defrule ask-hours-preparing
   (answer (question huge-nerd) (value yes))
   (not (answer (question hours-preparing)))
   (not (current-question))
   =>
   (assert (current-question (id hours-preparing) (options yes no))))

(defrule recommend-warhammer
   (answer (question hours-preparing) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game warhammer))))

(defrule ask-spending-money
   (answer (question hours-preparing) (value no))
   (not (answer (question spending-money)))
   (not (current-question))
   =>
   (assert (current-question (id spending-money) (options yes no))))

(defrule recommend-magic
   (answer (question spending-money) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game magic))))

(defrule ask-boomer-dreams
   (answer (question spending-money) (value no))
   (not (answer (question boomer-dreams)))
   (not (current-question))
   =>
   (assert (current-question (id boomer-dreams) (options yes no))))

(defrule recommend-battlestar-galactica
   (answer (question boomer-dreams) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game battlestar-galactica))))

(defrule ask-monty-python
   (answer (question boomer-dreams) (value no))
   (not (answer (question monty-python)))
   (not (current-question))
   =>
   (assert (current-question (id monty-python) (options yes no))))

(defrule recommend-shadows-over-camelot
   (answer (question monty-python) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game shadows-over-camelot))))

(defrule ask-zombies
   (answer (question monty-python) (value no))
   (not (answer (question zombies)))
   (not (current-question))
   =>
   (assert (current-question (id zombies) (options yes no))))

(defrule recommend-last-night-on-earth
   (answer (question zombies) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game last-night-on-earth))))

(defrule ask-monsters-or-viruses
   (answer (question zombies) (value no))
   (not (answer (question monsters-or-viruses)))
   (not (current-question))
   =>
   (assert (current-question (id monsters-or-viruses) (options monster virus))))

(defrule recommend-dungeon-run
   (answer (question monsters-or-viruses) (value monster))
   (not (recommendation))
   =>
   (assert (recommendation (game dungeon-run))))

(defrule recommend-pandemic
   (answer (question monsters-or-viruses) (value virus))
   (not (recommendation))
   =>
   (assert (recommendation (game pandemic))))

; GET ALONG / GAMBLE / OVER 50

(defrule ask-get-along
   (answer (question huge-nerd) (value no))
   (not (answer (question get-along)))
   (not (current-question))
   =>
   (assert (current-question (id get-along) (options yes no))))

(defrule ask-private-investigator
   (answer (question get-along) (value yes))
   (not (answer (question private-investigator)))
   (not (current-question))
   =>
   (assert (current-question (id private-investigator) (options yes no))))

(defrule recommend-arkham-horror
   (answer (question private-investigator) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game arkham-horror))))

(defrule recommend-cosmic-encounter
   (answer (question private-investigator) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game cosmic-encounter))))

(defrule ask-gamble
   (answer (question get-along) (value no))
   (not (answer (question gamble)))
   (not (current-question))
   =>
   (assert (current-question (id gamble) (options yes no))))

(defrule recommend-rummoli
   (answer (question gamble) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game rummoli))))

(defrule ask-over-50
   (answer (question gamble) (value no))
   (not (answer (question over-50)))
   (not (current-question))
   =>
   (assert (current-question (id over-50) (options yes no))))

(defrule ask-more-than-two
   (answer (question over-50) (value yes))
   (not (answer (question more-than-two)))
   (not (current-question))
   =>
   (assert (current-question (id more-than-two) (options yes no))))

(defrule recommend-cribbage
   (answer (question more-than-two) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game cribbage))))

(defrule ask-mensa
   (answer (question more-than-two) (value no))
   (not (answer (question mensa)))
   (not (current-question))
   =>
   (assert (current-question (id mensa) (options yes no))))

(defrule recommend-backgammon
   (answer (question mensa) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game backgammon))))

(defrule ask-chess-cliche
   (answer (question mensa) (value yes))
   (not (answer (question chess-cliche)))
   (not (current-question))
   =>
   (assert (current-question (id chess-cliche) (options yes no))))

(defrule recommend-chess
   (answer (question chess-cliche) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game chess))))

(defrule recommend-go
   (answer (question chess-cliche) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game go))))

; PARTY GAME

(defrule ask-party-game
   (answer (question over-50) (value no))
   (not (answer (question party-game)))
   (not (current-question))
   =>
   (assert (current-question (id party-game) (options yes no))))

(defrule ask-get-laid
   (answer (question party-game) (value yes))
   (not (answer (question get-laid)))
   (not (current-question))
   =>
   (assert (current-question (id get-laid) (options yes no))))

(defrule recommend-twister
   (answer (question get-laid) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game twister))))

(defrule ask-embarrass-friends
   (answer (question get-laid) (value no))
   (not (answer (question embarrass-friends)))
   (not (current-question))
   =>
   (assert (current-question (id embarrass-friends) (options yes no))))

(defrule ask-thug-or-artist
   (answer (question embarrass-friends) (value yes))
   (not (answer (question thug-or-artist)))
   (not (current-question))
   =>
   (assert (current-question (id thug-or-artist) (options thug artist))))

(defrule recommend-cash-n-guns
   (answer (question thug-or-artist) (value thug))
   (not (recommendation))
   =>
   (assert (recommendation (game cash-n-guns))))

(defrule recommend-cranium
   (answer (question thug-or-artist) (value artist))
   (not (recommendation))
   =>
   (assert (recommendation (game cranium))))

(defrule ask-creative-liar
   (answer (question embarrass-friends) (value no))
   (not (answer (question creative-liar)))
   (not (current-question))
   =>
   (assert (current-question (id creative-liar) (options yes no))))

(defrule recommend-beyond-balderdash
   (answer (question creative-liar) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game beyond-balderdash))))

(defrule ask-good-with-hands
   (answer (question creative-liar) (value no))
   (not (answer (question good-with-hands)))
   (not (current-question))
   =>
   (assert (current-question (id good-with-hands) (options yes no))))

(defrule recommend-jenga
   (answer (question good-with-hands) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game jenga))))

(defrule ask-words-or-trivia
   (answer (question good-with-hands) (value no))
   (not (answer (question words-or-trivia)))
   (not (current-question))
   =>
   (assert (current-question (id words-or-trivia) (options trivia words))))

(defrule recommend-wits-and-wagers
   (answer (question words-or-trivia) (value trivia))
   (not (recommendation))
   =>
   (assert (recommendation (game wits-and-wagers))))

(defrule recommend-taboo
   (answer (question words-or-trivia) (value words))
   (not (recommendation))
   =>
   (assert (recommendation (game taboo))))

; (KNOW IT ALL -> EUROGAMES)

(defrule ask-know-it-all
   (answer (question party-game) (value no))
   (not (answer (question know-it-all)))
   (not (current-question))
   =>
   (assert (current-question (id know-it-all) (options yes no))))

(defrule recommend-trivial-pursuit
   (answer (question know-it-all) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game trivial-pursuit))))

(defrule ask-straight-as
   (answer (question know-it-all) (value no))
   (not (answer (question straight-as)))
   (not (current-question))
   =>
   (assert (current-question (id straight-as) (options yes no))))

(defrule recommend-scrabble
   (answer (question straight-as) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game scrabble))))

(defrule ask-train-fetish
   (answer (question straight-as) (value no))
   (not (answer (question train-fetish)))
   (not (current-question))
   =>
   (assert (current-question (id train-fetish) (options yes no))))

(defrule ask-enjoy-economics
   (answer (question train-fetish) (value yes))
   (not (answer (question enjoy-economics)))
   (not (current-question))
   =>
   (assert (current-question (id enjoy-economics) (options yes no))))

(defrule recommend-steam
   (answer (question enjoy-economics) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game steam))))

(defrule recommend-ticket-to-ride
   (answer (question enjoy-economics) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game ticket-to-ride))))

(defrule ask-simple-rules
   (answer (question train-fetish) (value no))
   (not (answer (question simple-rules)))
   (not (current-question))
   =>
   (assert (current-question (id simple-rules) (options yes no))))

(defrule ask-words-or-tiles
   (answer (question simple-rules) (value yes))
   (not (answer (question words-or-tiles)))
   (not (current-question))
   =>
   (assert (current-question (id words-or-tiles) (options words tiles))))

(defrule recommend-scattergories
   (answer (question words-or-tiles) (value words))
   (not (recommendation))
   =>
   (assert (recommendation (game scattergories))))

(defrule recommend-qwirkle
   (answer (question words-or-tiles) (value tiles))
   (not (recommendation))
   =>
   (assert (recommendation (game qwirkle))))

(defrule ask-constant-hard-choices
   (answer (question simple-rules) (value no))
   (not (answer (question constant-hard-choices)))
   (not (current-question))
   =>
   (assert (current-question (id constant-hard-choices) (options yes no))))

(defrule ask-farming-fetish
   (answer (question constant-hard-choices) (value yes))
   (not (answer (question farming-fetish)))
   (not (current-question))
   =>
   (assert (current-question (id farming-fetish) (options yes no))))

(defrule recommend-agricola
   (answer (question farming-fetish) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game agricola))))

(defrule ask-buy-two-games
   (answer (question farming-fetish) (value no))
   (not (answer (question buy-two-games)))
   (not (current-question))
   =>
   (assert (current-question (id buy-two-games) (options yes no))))

(defrule recommend-settlers-of-catan
   (answer (question buy-two-games) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game settlers-of-catan))))

(defrule recommend-cities-and-knights
   (answer (question buy-two-games) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game cities-and-knights))))

(defrule ask-card-deck-based
   (answer (question constant-hard-choices) (value no))
   (not (answer (question card-deck-based)))
   (not (current-question))
   =>
   (assert (current-question (id card-deck-based) (options yes no))))

(defrule ask-complexity
   (answer (question card-deck-based) (value yes))
   (not (answer (question complexity)))
   (not (current-question))
   =>
   (assert (current-question (id complexity) (options less more))))

(defrule recommend-7-wonders
   (answer (question complexity) (value less))
   (not (recommendation))
   =>
   (assert (recommendation (game seven-wonders))))

(defrule recommend-dominion
   (answer (question complexity) (value more))
   (not (recommendation))
   =>
   (assert (recommendation (game dominion))))

(defrule ask-plan-strat-before-turn
   (answer (question card-deck-based) (value no))
   (not (answer (question plan-strat-before-turn)))
   (not (current-question))
   =>
   (assert (current-question (id plan-strat-before-turn) (options yes no))))

(defrule ask-defined-turns-or-no-dt
   (answer (question plan-strat-before-turn) (value yes))
   (not (answer (question defined-turns-or-no-dt)))
   (not (current-question))
   =>
   (assert (current-question (id defined-turns-or-no-dt) (options turns no-dt))))

(defrule recommend-carcassonne
   (answer (question defined-turns-or-no-dt) (value turns))
   (not (recommendation))
   =>
   (assert (recommendation (game carcassonne))))

(defrule recommend-pillars-of-the-earth
   (answer (question defined-turns-or-no-dt) (value no-dt))
   (not (recommendation))
   =>
   (assert (recommendation (game pillars-of-the-earth))))

(defrule ask-serious-geeks
   (answer (question plan-strat-before-turn) (value no))
   (not (answer (question serious-geeks)))
   (not (current-question))
   =>
   (assert (current-question (id serious-geeks) (options yes no))))

(defrule recommend-puerto-rico
   (answer (question serious-geeks) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game puerto-rico))))

(defrule recommend-domaine
   (answer (question serious-geeks) (value no))
   (not (recommendation))
   =>
   (assert (recommendation (game domaine))))