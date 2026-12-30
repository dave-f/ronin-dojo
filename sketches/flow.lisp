; Flow: strands drifting through a field of sines. Every run is a new field.
(resize 1000 1000)
(fill (rect 0 0 1000 1000) "#10131c")
(def s1 (random 0 100))
(def s2 (random 0 100))
(def hue (random 0 360))
(defn field (x y)
  (mul 2.2
    (add
      (sin (add s1 (mul x 0.0045) (mul 1.3 (sin (mul y 0.004)))))
      (cos (add s2 (mul y 0.0052) (mul 1.1 (sin (mul x 0.0034))))))))
(each (range 1 1500)
  (λ (i)
    ((def p (pos (random -50 1050) (random -50 1050)))
     (def tint (field p:x p:y))
     (def strand (map (range 1 (random 20 90))
       (λ (n)
         (def a (field p:x p:y))
         (set p "x" (add p:x (mul 5 (cos a))) "y" (add p:y (mul 5 (sin a))))
         (pos p:x p:y))))
     (stroke strand
       (hsl (add hue (mul tint 22)) 75 (random 45 75) 0.55)
       (random 0.6 3.2)))))
