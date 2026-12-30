# ronin-dojo

A place to play with [Ronin](https://github.com/hundredrabbits/Ronin), the procedural graphics tool by [Hundred Rabbits](https://100r.co/site/ronin.html): sketches, plus a few changes to the tool.

## Gallery

Click an image for its script.

<table>
<tr>
<td width="33%"><a href="sketches/enso.lisp"><img src="sketches/images/enso.jpg" alt="A black brushed circle with a red seal"></a><br><code>enso</code></td>
<td width="33%"><a href="sketches/mountains.lisp"><img src="sketches/images/mountains.jpg" alt="Misty ink mountains under a red sun"></a><br><code>mountains</code></td>
<td width="33%"><a href="sketches/flow.lisp"><img src="sketches/images/flow.jpg" alt="Glowing strands following a swirling field"></a><br><code>flow</code></td>
</tr>
<tr>
<td width="33%"><a href="sketches/attractor.lisp"><img src="sketches/images/attractor.jpg" alt="A neon Clifford attractor"></a><br><code>attractor</code></td>
<td width="33%"><a href="sketches/seigaiha.lisp"><img src="sketches/images/seigaiha.jpg" alt="Japanese wave pattern in teal to indigo"></a><br><code>seigaiha</code></td>
<td width="33%"><a href="sketches/phyllotaxis.lisp"><img src="sketches/images/phyllotaxis.jpg" alt="A sunflower spiral of coloured dots"></a><br><code>phyllotaxis</code></td>
</tr>
<tr>
<td width="33%"><a href="sketches/cmyk.lisp"><img src="sketches/images/cmyk.jpg" alt="Girl with a Pearl Earring in four-colour print dots"></a><br><code>cmyk</code></td>
<td width="33%"><a href="sketches/misprint.lisp"><img src="sketches/images/misprint.jpg" alt="The same painting with its ink colours out of line"></a><br><code>misprint</code></td>
<td width="33%"><a href="sketches/brush.lisp"><img src="sketches/images/brush.jpg" alt="The same painting redone in short brush strokes"></a><br><code>brush</code></td>
</tr>
</table>

`enso`, `mountains`, `flow` and `brush` are different on every run.

`cmyk`, `misprint` and `brush` redraw a photo, as does `engraving`, and `crop` just crops one: paste in the script, drop an image on the window, then press Ctrl+Enter. The one shown is Vermeer's *Girl with a Pearl Earring* (`sketches/images/vermeer.jpg`), public domain, from [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:1665_Girl_with_a_Pearl_Earring.jpg).

## Use

Open `index.html` in a browser, paste in a script from `sketches/` or `examples/`, and press Ctrl+Enter. `README.txt` is Ronin's own manual.

## Changes from upstream

Based on upstream commit `270ffe0`.

- The script autosaves in the browser and is restored, but not run, on reload.
- Alt+Enter runs only the selected text.
- Hovering over the canvas shows the position, colour and canvas size. Dragging shows the rect.
- Dropping an image shows its size.
- `;` comments work after code, and on the last line.
- Re-indent keeps your line breaks, so it no longer pulls code into comments.
- The `blur` kernel is symmetrical.
- `build.py` replaces the Node build script.

## Develop

Edit `scripts/` and `links/`, then run `python3 build.py` to regenerate `index.html`.

## Licence

Ronin is by Hundred Rabbits. The code is MIT (`LICENSE`); its text and assets are CC BY-NC-SA 4.0 (`LICENSE.by-nc-sa-4.0.md`).
