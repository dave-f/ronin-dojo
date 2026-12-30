#!/usr/bin/env python3
"""Bundle scripts/ and links/ into the single-file index.html.

Python port of upstream's scripts/lib/build.js, so Node isn't needed.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def read_all(folder, ext):
    return '\n'.join(p.read_text(encoding='utf-8') for p in sorted((ROOT / folder).glob('*' + ext)))


def cleanup(txt):
    keep = []
    for line in txt.split('\n'):
        s = line.strip()
        if not s or s.startswith('//') or ('/*' in line and '*/' in line):
            continue
        keep.append(line)
    return '\n'.join(keep) + '\n'


html = f"""<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ronin</title>
  </head>
  <body>
    <script>
{read_all('scripts/lib', '.js')}
{read_all('scripts', '.js')}
      const client = new Client()
      client.install(document.body)
      window.addEventListener('load', () => {{
        client.start()
      }})
    </script>
    <style>
{read_all('links', '.css')}
    </style>
  </body>
</html>"""

(ROOT / 'index.html').write_text(cleanup(html), encoding='utf-8')
print('Built index.html')
