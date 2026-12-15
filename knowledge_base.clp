(deftemplate answer
   (slot question)
   (slot value))

(deftemplate current-question
   (slot id)
   (multislot options))

(deftemplate recommendation
   (slot game))

; START

(defrule ask-playing-with-children
   (not (answer (question playing-with-children)))
   (not (current-question))
   (not (recommendation))
   =>
   (assert (current-question (id playing-with-children) (options yes no))))

; DZIECI: YES

(defrule ask-younger-than-7
   (answer (question playing-with-children) (value yes))
   (not (answer (question younger-than-7)))
   (not (current-question))
   =>
   (assert (current-question (id younger-than-7) (options yes no))))

(defrule ask-crushing-defeat
   (answer (question younger-than-7) (value no))
   (not (answer (question crushing-defeat)))
   (not (current-question))
   =>
   (assert (current-question (id crushing-defeat) (options yes no))))

(defrule recommend-monopoly
   (answer (question crushing-defeat) (value yes))
   (not (recommendation))
   =>
   (assert (recommendation (game monopoly))))

