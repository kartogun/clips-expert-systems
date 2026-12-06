;;; Lab 3, task 1 - family sentences printed by rules
;;; Lobanov Denys, IN-31.2

(deftemplate parent-of
   (slot parent)
   (slot child)
   (slot relation (allowed-values father mother)))

(deftemplate parents-of
   (slot child)
   (multislot parents))

(deftemplate family-role
   (slot person)
   (slot role (allowed-values father mother son daughter)))

(deftemplate gender
   (slot person)
   (slot sex (allowed-values male female)))

(deffacts john-family
   (parent-of (parent Tom) (child John) (relation father))
   (parent-of (parent Susan) (child John) (relation mother))
   (parents-of (child John) (parents Tom Susan))
   (family-role (person Tom) (role father))
   (family-role (person Susan) (role mother))
   (family-role (person John) (role son))
   (gender (person Tom) (sex male))
   (gender (person Susan) (sex female))
   (gender (person John) (sex male)))

;;; salience sets the order of the sentences (90 -> 10)

(defrule father-of
   (declare (salience 90))
   (parent-of (parent ?p) (child ?c) (relation father))
   =>
   (printout t "The father of " ?c " is " ?p "." crlf))

(defrule mother-of
   (declare (salience 80))
   (parent-of (parent ?p) (child ?c) (relation mother))
   =>
   (printout t "The mother of " ?c " is " ?p "." crlf))

(defrule parents-sentence
   (declare (salience 70))
   (parents-of (child ?c) (parents ?p1 ?p2))
   =>
   (printout t "The parents of " ?c " are " ?p1
               " and " ?p2 "." crlf))

(defrule is-father
   (declare (salience 60))
   (family-role (person ?p) (role father))
   =>
   (printout t ?p " is a father." crlf))

(defrule is-mother
   (declare (salience 50))
   (family-role (person ?p) (role mother))
   =>
   (printout t ?p " is a mother." crlf))

(defrule is-son
   (declare (salience 40))
   (family-role (person ?p) (role son))
   =>
   (printout t ?p " is a son." crlf))

;;; gender sentences: father, then mother, then son

(defrule father-gender
   (declare (salience 30))
   (family-role (person ?p) (role father))
   (gender (person ?p) (sex ?s))
   =>
   (printout t ?p " is a " ?s "." crlf))

(defrule mother-gender
   (declare (salience 20))
   (family-role (person ?p) (role mother))
   (gender (person ?p) (sex ?s))
   =>
   (printout t ?p " is a " ?s "." crlf))

(defrule son-gender
   (declare (salience 10))
   (family-role (person ?p) (role son))
   (gender (person ?p) (sex ?s))
   =>
   (printout t ?p " is a " ?s "." crlf))
