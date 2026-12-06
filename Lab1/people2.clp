(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female)))

(deffacts people
   (person (name Denys Lobanov)   (age 19) (gender male))
   (person (name Olena Kovalenko) (age 20) (gender female))
   (person (name Ivan Petrenko)   (age 20) (gender male)))
