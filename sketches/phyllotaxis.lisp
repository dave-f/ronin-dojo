; Phyllotaxis: the sunflower spiral. Try 2.4 or 2.1 for the angle.
(resize 800 800)
(fill (rect 0 0 800 800) "#111")
(each (range 1 900)
  (λ (i)
    ((def a (mul i 2.39996))
     (def r (mul 12 (sqrt i)))
     (fill (circle
       (add 400 (mul r (cos a)))
       (add 400 (mul r (sin a)))
       (add 1 (div i 130)))
       (hsl (mod (mul i 0.7) 360) 80 60)))))
