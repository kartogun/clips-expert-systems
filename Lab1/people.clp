(deftemplate person
   (slot name)
   (slot age)
   (slot gender))

(deffacts people
   (person (name Denys) (age 19) (gender male))
   (person (name Olena) (age 20) (gender female))
   (person (name Ivan)  (age 20) (gender male)))
