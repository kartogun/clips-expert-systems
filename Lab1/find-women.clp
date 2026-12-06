(defrule find-women
   (person (name $?name) (age ?age) (gender female))
   =>
   (printout t "Woman: " (implode$ ?name) ", " ?age crlf))
