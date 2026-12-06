(defrule find-by-age
   (person (name $?name) (age 20))
   =>
   (printout t "Age 20: " (implode$ ?name) crlf))
