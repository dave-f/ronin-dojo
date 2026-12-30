; Clifford attractor: one point, hopping 250,000 times. Takes a few seconds.
; Try -1.7 1.8 -1.9 -0.4, or 1.5 -1.8 1.6 0.9, for a b c d.
(resize 900 900)
(fill (rect 0 0 900 900) "#0b0a12")
(def a -1.4)
(def b 1.6)
(def c 1.0)
(def d 0.7)
(def p (pos 0.1 0.1))
; Scale to fit, whatever c and d are
(def sx (div 420 (add 1 (max c (sub 0 c)))))
(def sy (div 420 (add 1 (max d (sub 0 d)))))
(each (range 1 250000)
  (λ (i)
    ((def x (add (sin (mul a p:y)) (mul c (cos (mul a p:x)))))
     (def y (add (sin (mul b p:x)) (mul d (cos (mul b p:y)))))
     (def hop (distance p (pos x y)))
     (set p "x" x "y" y)
     (fill
       (rect (add 450 (mul x sx)) (add 450 (mul y sy)) 1 1)
       (hsl (add 190 (mul hop 50)) 85 66 0.35)))))
