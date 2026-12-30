# ronin-dojo

A place to play with [Ronin](https://github.com/hundredrabbits/Ronin), the procedural graphics tool by [Hundred Rabbits](https://100r.co/site/ronin.html): sketches, plus a few changes to the tool.

## Use

Open `index.html` in a browser, paste in a script from `sketches/` or `examples/`, and press Ctrl+Enter. `README.txt` is Ronin's own manual.

## Changes from upstream

Based on upstream commit `270ffe0`.

- The script autosaves in the browser and is restored, but not run, on reload.
- Alt+Enter runs only the selected text.
- `;` comments work after code, and on the last line.
- Re-indent keeps your line breaks, so it no longer pulls code into comments.
- The `blur` kernel is symmetrical.
- `build.py` replaces the Node build script.

## Develop

Edit `scripts/` and `links/`, then run `python3 build.py` to regenerate `index.html`.

## Licence

Ronin is by Hundred Rabbits. The code is MIT (`LICENSE`); its text and assets are CC BY-NC-SA 4.0 (`LICENSE.by-nc-sa-4.0.md`).
