;; Circle area and circumference; draws the selected circle.
(defun c:CIRCCALC (/ cen edge r area circ)
  (setq cen (getpoint "\nCircle center: "))
  (if cen (progn
    (setq edge (getdist cen "\nRadius: "))
    (if (and edge (> edge 0.0)) (progn
      (setq r edge area (* pi r r) circ (* 2.0 pi r))
      (princ (strcat "\nRadius=" (rtos r 2 3) " Area=" (rtos area 2 3)
        " Circumference=" (rtos circ 2 3)))
      (command "_.CIRCLE" cen r)
    ) (princ "\nRadius must be positive."))
  )) (princ))
(princ "\nLoaded CIRCCALC. Type CIRCCALC to calculate and draw.") (princ)
