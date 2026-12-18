# Only rebuild the actors, without rewriting the scenery or sound files.
from pathlib import Path
src=Path("Studio/art.py").read_text()
exec(src[:src.index('for j in range(3):\n new(128')])

