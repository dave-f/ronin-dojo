; Misprint: the CMYK sketch with its inks out of line, like a cheap old comic.
; Paste this in, drop a photo on the window, then Ctrl+Enter.
(def photo (open $path 4))
(def cell 12)
; Dots carry on past the edges, so a shifted ink still covers the page
(def margin 36)
(def reach (add 5 (ceil (div (distance (pos 0 0) (pos photo:w photo:h)) cell 2))))
; How much of each ink a colour needs, from 0 to 1. Black takes the deep shadows,
; and squaring it leaves the lighter greys to the coloured inks.
(defn black (c) (sq (sub 1 (div (max c:r c:g c:b) 255))))
(defn ink (c channel)
  (div (sub 1 (div channel 255) (black c)) (max 0.01 (sub 1 (black c)))))
(defn screen (angle amount)
  (def dots (list))
  (def co (cos (rad angle)))
  (def si (sin (rad angle)))
  (each (range (sub 0 reach) reach)
    (λ (v)
      (each (range (sub 0 reach) reach)
        (λ (u)
          (def x (add (div photo:w 2) (mul cell (sub (mul u co) (mul v si)))))
          (def y (add (div photo:h 2) (mul cell (add (mul u si) (mul v co)))))
          (if (and (gt x (sub 0 margin)) (lt x (add photo:w margin)) (gt y (sub 0 margin)) (lt y (add photo:h margin)))
            (push dots (circle x y
              (mul cell 0.62 (sqrt (clamp (amount (pick (rect
                (floor (clamp (sub x (div cell 2)) 0 (sub photo:w cell)))
                (floor (clamp (sub y (div cell 2)) 0 (sub photo:h cell)))
                cell cell))) 0 1))))))))))
  dots)
; Read the whole photo first, as drawing covers it up
(def cyans (screen 15 (λ (c) (ink c c:r))))
(def magentas (screen 75 (λ (c) (ink c c:g))))
(def yellows (screen 0 (λ (c) (ink c c:b))))
(def blacks (screen 45 (λ (c) (black c))))
(fill photo "#fdfaf2")
; Ronin has no blend modes, so ask the canvas for one: inks darken as they overlap
(def doc (get (js) "document"))
(def canvas ((js-bind doc:querySelector doc) "#surface"))
(def context ((js-bind canvas:getContext canvas) "2d"))
(set context "globalCompositeOperation" "multiply")
; The last two numbers are how far each ink has slipped, across and down
(defn print-ink (dots color across down)
  (each dots (λ (dot)
    (if (gt dot:r 0.6)
      (fill (circle (add dot:cx across) (add dot:cy down) dot:r) color)))))
(print-ink yellows "#ffee00" -7 10)
(print-ink magentas "#ec1a8d" 12 4)
(print-ink cyans "#00a9e6" -11 -5)
(print-ink blacks "#231f20" 0 0)
(set context "globalCompositeOperation" "source-over")
