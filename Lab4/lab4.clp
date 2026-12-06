;;; Lab 4 - functions in CLIPS (deffunction)
;;; Shrub selection expert system from lab 3, variant 6
;;; Lobanov Denys, IN-31.2

;;; ===== templates =====

(deftemplate shrub
   (slot name)
   (multislot features
      (allowed-values cold shade drought wet-soil acid-soil
                      city container easy-care fast-growth)))

;;; input: all wanted features in one fact
(deftemplate request
   (multislot features
      (allowed-values cold shade drought wet-soil acid-soil
                      city container easy-care fast-growth)))

;;; list of all known features
(defglobal ?*features* =
   (create$ cold shade drought wet-soil acid-soil
            city container easy-care fast-growth))

;;; ===== facts =====

(deffacts shrubs
   (shrub (name smooth-hydrangea)
          (features city container fast-growth))
   (shrub (name oleander)
          (features container))
   (shrub (name bayberry)
          (features cold shade drought wet-soil))
   (shrub (name honeysuckle)
          (features city easy-care fast-growth))
   (shrub (name gardenia)
          (features drought city container
                    easy-care fast-growth))
   (shrub (name common-juniper)
          (features cold drought acid-soil city))
   (shrub (name sweet-pepperbush)
          (features cold shade wet-soil acid-soil))
   (shrub (name tatarian-dogwood)
          (features cold shade wet-soil
                    easy-care fast-growth))
   (shrub (name japanese-aucuba)
          (features shade container))
   (shrub (name rhodora)
          (features cold drought)))

;;; ===== functions =====

(deffunction feature-name (?f)
   "readable name of a feature"
   (switch ?f
      (case cold then "cold resistant")
      (case shade then "shade tolerant")
      (case drought then "drought resistant")
      (case wet-soil then "tolerates wet soil")
      (case acid-soil then "tolerates acid soil")
      (case city then "tolerates city conditions")
      (case container then "good for containers")
      (case easy-care then "easy to grow")
      (case fast-growth then "fast growing")
      (default ?f)))

(deffunction describe-features (?list)
   "list of readable names for a list of features"
   (bind ?result (create$))
   (progn$ (?f ?list)
      (bind ?result (create$ ?result (feature-name ?f))))
   ?result)

(deffunction suits (?have ?need)
   "TRUE if every needed feature is in the list ?have"
   (progn$ (?f ?need)
      (if (not (member$ ?f ?have))
         then (return FALSE)))
   TRUE)

(deffunction find-shrubs (?need)
   "names of all shrubs that have every needed feature"
   (bind ?result (create$))
   (do-for-all-facts ((?s shrub)) (suits ?s:features ?need)
      (bind ?result (create$ ?result ?s:name)))
   ?result)

(deffunction print-list (?title $?items)
   "prints a title and the items, returns their number"
   (printout t ?title crlf)
   (if (= (length$ ?items) 0)
      then (printout t "   none" crlf)
      else (progn$ (?i ?items)
              (printout t "   " ?i crlf)))
   (length$ ?items))

(deffunction want ($?features)
   "input: checks the features and asserts a request"
   (if (= (length$ ?features) 0) then
      (printout t "Give at least one feature" crlf)
      (return FALSE))
   (progn$ (?f ?features)
      (if (not (member$ ?f ?*features*)) then
         (printout t "Unknown feature: " ?f crlf)
         (return FALSE)))
   (assert (request (features ?features))))

;;; ===== rules =====

(defrule choose-shrubs
   (request (features $?need))
   =>
   (print-list "Wanted features:"
               (expand$ (describe-features $?need)))
   (print-list "Suitable shrubs:"
               (expand$ (find-shrubs $?need))))

(defrule too-many-shrubs
   (declare (salience -10))
   (request (features $?need))
   (test (>= (length$ (find-shrubs $?need)) 3))
   =>
   (printout t "Tip: add more features to narrow the choice."
             crlf))

(defrule no-shrubs
   (declare (salience -10))
   (request (features $?need))
   (test (= (length$ (find-shrubs $?need)) 0))
   =>
   (printout t "Tip: remove some features." crlf))
