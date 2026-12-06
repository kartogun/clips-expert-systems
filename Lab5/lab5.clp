;;; Lab 5 - individual task 6: baseball team puzzle
;;; Lobanov Denys, IN-31.2, variant 6

;;; ===== templates =====

(deftemplate player (slot name))

;;; position on the field: battery and infield / outfield
(deftemplate position
   (slot name)
   (slot group (allowed-values infield outfield)))

;;; "player cannot play on this position"
(deftemplate cannot (slot player) (slot position))

;;; marital status of a player or of a position
(deftemplate player-status
   (slot player) (slot married (allowed-values yes no)))
(deftemplate position-status
   (slot position) (slot married (allowed-values yes no)))

;;; player known to be in a group of positions
(deftemplate player-group
   (slot player)
   (slot group (allowed-values infield outfield)))

(deftemplate taller (slot who) (slot than))

;;; ===== facts =====

(deffacts team
   (player (name Andy))  (player (name Ed))
   (player (name Harry)) (player (name Paul))
   (player (name Allen)) (player (name Sam))
   (player (name Bill))  (player (name Jerry))
   (player (name Mike))
   (position (name pitcher) (group infield))
   (position (name catcher) (group infield))
   (position (name first-base) (group infield))
   (position (name second-base) (group infield))
   (position (name third-base) (group infield))
   (position (name shortstop) (group infield))
   (position (name left-field) (group outfield))
   (position (name center-field) (group outfield))
   (position (name right-field) (group outfield)))

(deffacts clues
   ;; 1. Andy dislikes the catcher
   (cannot (player Andy) (position catcher))
   ;; 2. Ed's sister is engaged to the second baseman
   (cannot (player Ed) (position second-base))
   ;; 4. Harry and the third baseman live in one house
   (cannot (player Harry) (position third-base))
   ;; 5. Paul and Allen won from the pitcher
   (cannot (player Paul) (position pitcher))
   (cannot (player Allen) (position pitcher))
   ;; 6. Ed and the outfielders play poker
   (cannot (player Ed) (position left-field))
   (cannot (player Ed) (position center-field))
   (cannot (player Ed) (position right-field))
   ;; 7. the pitcher has a wife
   (position-status (position pitcher) (married yes))
   ;; 8. battery and infield except Allen, Harry, Andy
   ;;    are shorter than Sam
   (player-group (player Sam) (group outfield))
   (player-group (player Allen) (group infield))
   (player-group (player Harry) (group infield))
   (player-group (player Andy) (group infield))
   ;; 9. Paul, Andy and the shortstop lost at the races
   (cannot (player Paul) (position shortstop))
   (cannot (player Andy) (position shortstop))
   ;; 10. Paul, Harry, Bill and the catcher lost
   ;;     to the second baseman
   (cannot (player Paul) (position catcher))
   (cannot (player Harry) (position catcher))
   (cannot (player Bill) (position catcher))
   (cannot (player Paul) (position second-base))
   (cannot (player Harry) (position second-base))
   (cannot (player Bill) (position second-base))
   ;; 11. Sam is getting divorced
   (player-status (player Sam) (married yes))
   ;; 12. the catcher and the third baseman have children
   (position-status (position catcher) (married yes))
   (position-status (position third-base) (married yes))
   ;; 13. Ed, Paul, Jerry, right and center fielders
   ;;     are bachelors
   (player-status (player Ed) (married no))
   (player-status (player Paul) (married no))
   (player-status (player Jerry) (married no))
   (position-status (position right-field) (married no))
   (position-status (position center-field) (married no))
   ;;     (five different people)
   (cannot (player Ed) (position right-field))
   (cannot (player Paul) (position right-field))
   (cannot (player Paul) (position center-field))
   (cannot (player Jerry) (position right-field))
   (cannot (player Jerry) (position center-field))
   ;; 14. the shortstop, the third baseman and Bill won
   (cannot (player Bill) (position shortstop))
   (cannot (player Bill) (position third-base))
   ;; 16-18. Jerry > Bill > Mike, all heavier than 3rd base
   (taller (who Jerry) (than Bill))
   (taller (who Bill) (than Mike))
   (cannot (player Jerry) (position third-base))
   (cannot (player Mike) (position third-base))
   ;; 19. Sam, the catcher and the 3rd baseman are lefties
   (cannot (player Sam) (position catcher))
   (cannot (player Sam) (position third-base))
   ;; 20. Sam and the shortstop went to one school
   (cannot (player Sam) (position shortstop)))

;;; ===== rules: deriving new "cannot" facts =====

;;; a married player cannot have a bachelor's position
;;; and a bachelor cannot have a married position
(defrule marital-conflict
   (player-status (player ?n) (married ?m))
   (position-status (position ?p) (married ~?m))
   =>
   (assert (cannot (player ?n) (position ?p))))

;;; an infield player cannot play in the outfield
;;; and an outfield player cannot play in the infield
(defrule group-conflict
   (player-group (player ?n) (group ?g))
   (position (name ?p) (group ~?g))
   =>
   (assert (cannot (player ?n) (position ?p))))

;;; if A is taller than B and B taller than C,
;;; then A is taller than C
(defrule taller-transitive
   (taller (who ?a) (than ?b))
   (taller (who ?b) (than ?c))
   =>
   (assert (taller (who ?a) (than ?c))))

;;; ===== rule: searching for the team =====

(defrule find-team
   (declare (salience -10))
   (player (name ?c))
   (not (cannot (player ?c) (position catcher)))
   (player (name ?p&~?c))
   (not (cannot (player ?p) (position pitcher)))
   (player (name ?3b&~?c&~?p))
   (not (cannot (player ?3b) (position third-base)))
   (player (name ?2b&~?c&~?p&~?3b))
   (not (cannot (player ?2b) (position second-base)))
   (player (name ?ss&~?c&~?p&~?3b&~?2b))
   (not (cannot (player ?ss) (position shortstop)))
   (player (name ?1b&~?c&~?p&~?3b&~?2b&~?ss))
   (not (cannot (player ?1b) (position first-base)))
   (player (name ?cf&~?c&~?p&~?3b&~?2b&~?ss&~?1b))
   (not (cannot (player ?cf) (position center-field)))
   (player (name ?rf&~?c&~?p&~?3b&~?2b&~?ss&~?1b&~?cf))
   (not (cannot (player ?rf) (position right-field)))
   (player (name ?lf&~?c&~?p&~?3b&~?2b&~?ss&~?1b&~?cf&~?rf))
   (not (cannot (player ?lf) (position left-field)))
   ;; 3. the center fielder is taller than the right fielder
   (not (taller (who ?rf) (than ?cf)))
   ;; 15. Mike or Andy is an outfielder
   (test (or (member$ Mike (create$ ?lf ?cf ?rf))
             (member$ Andy (create$ ?lf ?cf ?rf))))
   =>
   (printout t "Pitcher:      " ?p crlf)
   (printout t "Catcher:      " ?c crlf)
   (printout t "First base:   " ?1b crlf)
   (printout t "Second base:  " ?2b crlf)
   (printout t "Third base:   " ?3b crlf)
   (printout t "Shortstop:    " ?ss crlf)
   (printout t "Left field:   " ?lf crlf)
   (printout t "Center field: " ?cf crlf)
   (printout t "Right field:  " ?rf crlf))
