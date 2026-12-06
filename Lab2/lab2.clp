;;; Lab 2 - CLIPS facts and templates
;;; Lobanov Denys, IN-31.2, variant 6

;;; ===== Task 1 =====

;;; "The father/mother of X is Y"
(deftemplate parent-of
   (slot parent)
   (slot child)
   (slot relation (allowed-values father mother)))

;;; "The parents of X are Y and Z"
(deftemplate parents-of
   (slot child)
   (multislot parents))

;;; "X is a father / mother / son"
(deftemplate family-role
   (slot person)
   (slot role (allowed-values father mother son daughter)))

;;; "X is a male / female"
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

;;; ===== Task 2 (variant 6) - animal decision tree =====

;;; inner node: question and links to the next nodes
(deftemplate decision-node
   (slot name)
   (slot question (type STRING))
   (slot yes-node)
   (slot no-node))

;;; leaf node: only the answer
(deftemplate answer-node
   (slot name)
   (slot animal))

;;; current position in the tree
(deftemplate current-node
   (slot name))

(deffacts animal-tree
   (decision-node (name n1)
                  (question "Is it very big?")
                  (yes-node n2) (no-node n3))
   (decision-node (name n2)
                  (question "Does it have a long neck?")
                  (yes-node n4) (no-node n5))
   (decision-node (name n3)
                  (question "Does it squeak?")
                  (yes-node n6) (no-node n7))
   (answer-node (name n4) (animal giraffe))
   (decision-node (name n5)
                  (question "Does it have a trunk?")
                  (yes-node n8) (no-node n9))
   (answer-node (name n6) (animal mouse))
   (answer-node (name n7) (animal squirrel))
   (answer-node (name n8) (animal elephant))
   (decision-node (name n9)
                  (question "Does it like to be in water?")
                  (yes-node n10) (no-node n11))
   (answer-node (name n10) (animal hippopotamus))
   (answer-node (name n11) (animal rhinoceros))
   (current-node (name n1)))

;;; ask the question and go down the tree
(defrule ask-question
   ?c <- (current-node (name ?n))
   (decision-node (name ?n) (question ?q)
                  (yes-node ?y) (no-node ?no))
   =>
   (retract ?c)
   (printout t ?q " (yes/no) ")
   (bind ?a (read))
   (while (and (neq ?a yes) (neq ?a no)) do
      (printout t "Please answer yes or no: ")
      (bind ?a (read)))
   (if (eq ?a yes)
      then (assert (current-node (name ?y)))
      else (assert (current-node (name ?no)))))

;;; leaf node reached - print the answer
(defrule give-answer
   ?c <- (current-node (name ?n))
   (answer-node (name ?n) (animal ?a))
   =>
   (retract ?c)
   (printout t "Animal: " ?a crlf))
