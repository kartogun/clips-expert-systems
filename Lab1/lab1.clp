;;; Lab 1 - CLIPS
;;; Lobanov Denys, IN-31.2

;;; Task 2 - deffacts
(deffacts what-day-is-it?
   (Today is Thursday)
   (Tomorrow is Friday))

;;; Task 3 - simple rule
(defrule what-day
   (Today is ?day)
   =>
   (printout t "Today is " ?day crlf))

;;; Task 4* - template person (multislot, type, allowed-values)
(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female)))

(deffacts people
   (person (name Denys Lobanov)   (age 19) (gender male))
   (person (name Olena Kovalenko) (age 20) (gender female))
   (person (name Ivan Petrenko)   (age 20) (gender male)))

;;; Task 5 - search rules
(defrule find-men
   (person (name $?name) (age ?age) (gender male))
   =>
   (printout t "Man: " (implode$ ?name) ", " ?age crlf))

(defrule find-women
   (person (name $?name) (age ?age) (gender female))
   =>
   (printout t "Woman: " (implode$ ?name) ", " ?age crlf))

(defrule find-by-name
   (person (name Olena $?surname) (age ?age))
   =>
   (printout t "Found by name: Olena " (implode$ ?surname)
             ", " ?age crlf))

(defrule find-by-age
   (person (name $?name) (age 20))
   =>
   (printout t "Age 20: " (implode$ ?name) crlf))
