(defrule find-by-name
   (person (name Olena $?surname) (age ?age))
   =>
   (printout t "Found by name: Olena " (implode$ ?surname)
             ", " ?age crlf))
