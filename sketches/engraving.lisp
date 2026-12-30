; Engraving: wavy lines that swell in the dark parts of a photo.
; Paste this in, drop a photo on the window, then Ctrl+Enter.
(def photo (open $path 4))
(def gap 9)
(def hop 5)
(def marks (list))
(defn wave (x y)
  (add y (mul 14 (sin (add (mul x 0.006) (mul y 0.004))))))
; Read the whole photo first, as drawing covers it up
(each (range -2 (add 2 (floor (div photo:h gap))))
  (λ (row)
    (each (range 0 (floor (div photo:w hop)))
      (λ (col)
        (def x (mul col hop))
        (def y (wave x (mul row gap)))
        (def c (pick (rect x (floor (clamp y 0 (sub photo:h 6))) 5 5)))
        (def dark (clamp (sub 1.05 (div (lum c) 235)) 0 1))
        (def mark (line x y (add x hop 0.7) (wave (add x hop 0.7) (mul row gap))))
        (set mark "size" (mul gap 0.95 dark))
        (push marks mark)))))
(fill photo "#f3ead7")
(each marks
  (λ (mark)
    (if (gt mark:size 0.4) (stroke mark "#1d2a44" mark:size))))
