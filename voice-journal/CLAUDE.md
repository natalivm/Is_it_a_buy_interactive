# Voice Trade Journal (this folder)

A standalone app that only shares the repository with the "Is it a BUY" gallery
one level up. The owner no longer uses that gallery, and none of the root
CLAUDE.md rules apply here: not its type-scale CI, not its fonts rule, not
`data.js`, not its deploy workflow. Nothing in this folder imports anything
from outside it.

- `parser.js` / `journal.js` are pure UMD modules (browser global + `require`).
  Keep them DOM-free, so `node --test test/*.test.js` covers the parsing and the money.
- A trade command must carry a price. That rule keeps stream chatter out of the
  journal, so don't relax it to "fix" a phrase. Add the phrase to the parser and a test.
- Spoken confirmations (`res.say` in `journal.js`) must never contain
  buy/sell: the mic would hear them and log them again.
- Overlay (HUD) sizes in `HUD_SIZES` (`app.js`) and the table in README.md are one
  decision. Change both together.
- Win/loss colours (`--win` / `--loss`) were picked with the dataviz palette
  validator for colour-blind separation. Plain green/red fails it, so don't swap them back.
