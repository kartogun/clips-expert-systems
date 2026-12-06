(defrule find-men
   (person (name $?name) (age ?age) (gender male))
   =>
   (printout t "Man: " (implode$ ?name) ", " ?age crlf))
