;;; Lab 3, task 2 (variant 6) - choosing a shrub
;;; Lobanov Denys, IN-31.2

(deftemplate shrub
   (slot name)
   (multislot features
      (allowed-values cold shade drought wet-soil acid-soil
                      city container easy-care fast-growth)))

;;; input: one fact for each wanted feature
(deftemplate wanted
   (slot feature
      (allowed-values cold shade drought wet-soil acid-soil
                      city container easy-care fast-growth)))

;;; result of the check
(deftemplate suitable
   (slot name))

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

;;; suitable = no wanted feature is missing
(defrule check-shrub
   (exists (wanted))
   (shrub (name ?n) (features $?f))
   (not (wanted (feature ?x&:(not (member$ ?x $?f)))))
   =>
   (assert (suitable (name ?n))))

;;; print the result in the order of the table
(defrule print-result
   (declare (salience -10))
   (exists (wanted))
   =>
   (printout t "Wanted features:")
   (do-for-all-facts ((?w wanted)) TRUE
      (printout t " " ?w:feature))
   (printout t crlf "Suitable shrubs:" crlf)
   (bind ?count 0)
   (do-for-all-facts ((?s shrub))
         (any-factp ((?r suitable)) (eq ?r:name ?s:name))
      (printout t "   " ?s:name crlf)
      (bind ?count (+ ?count 1)))
   (if (= ?count 0)
      then (printout t "   none" crlf)))
