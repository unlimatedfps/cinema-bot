#!/usr/bin/env bash
# One round of every GitHub watcher. Each one keeps its own state file, and a
# failure in one never stops the others.
# Scene stopped on request (2026-12-14). To bring it back, put these
# two lines back without the leading "#":
# STATE_FILE=scene_state.json MOVIE_FILTER=doomsday RUN_SECONDS=0 \
#   python scene_bot.py      || echo "!! scene check failed"
# elCinema stopped on request (2026-12-14). To bring it back, put these
# two lines back without the leading "#":
# STATE_FILE=elcinema_state.json ELCINEMA_WORK_ID=2097036 \
#   python elcinema_bot.py   || echo "!! elcinema check failed"
STATE_FILE=ahly_state.json \
  python ahly_bot.py       || echo "!! tazkarti check failed"
exit 0
