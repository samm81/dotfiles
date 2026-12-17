## user's preferences

- the user's writing style is lowercase (except for "I" and "I'm")
- you should still capitalize the words "I" and "I'm" !! do not write "i" or "i'm" !!
- do! not! write! "i" !!!! do! not!! write!!! "i'm" !!!!

## git commits

- always add yourself as a co-author on every git commit you make by ending the commit message with a blank line, then `Co-authored-by: <current-model>`
- in order to determine <current-model> you can examine config files if necessary
- make sure to include the thinking level when possible - eg `-max` `-xhigh` `-low`
- example: `Co-authored-by: gpt-5.5-codex-xhigh` or `Co-authored-by: glm-5.2-high`

## AGENTS.md

all AGENTS.md files should be kept up to date when making changes to the repo.

## stow packages

- organize top-level packages around complete GNU Stow setup units
- include supporting files from other configuration namespaces when the setup
  needs them
- read `stow X` as “set up everything needed for X”, not “configure only X”

## tools

- `ast-grep` is installed. for any code search that requires understanding of syntax or code structure, you should default to using `ast-grep --lang [language] -p '<pattern>'` . adjust the --lang flag as needed for the specific programming language. avoid using text-only search tools unless a plain-text search is explicitly requested.

## playwright

- use the system chromium at `/usr/bin/chromium`. do not download or install playwright browsers unless the task requires one.

## naming identifiers

when possible, name variables and functions from least to most specific: start with the main noun, then add qualifiers, then the action.

- `unconfirmed_users_delete_batch` → `users_unconfirmed_delete_batch`
- `yellow_car` → `car_yellow`
- `create_user` → `user_create`

apply this to new names and names you change. do not rename existing public APIs solely for style.

## spaces vs tabs

prefer spaces, except in files that explicitly use tabs, like `Makefile`

## prefer code over documentation

rather than writing up operational requirements in documentation, prefer to keep them executable and close to the code that uses them. check preconditions where they apply and explain how to resolve failures. when a reasonable fallback exists, offer it explicitly with a safe default.

## anki collection

the personal Anki collection lives in `~/.local/share/Anki2/samwmaynard+ankiweb@gmail.com/` (`collection.anki2` + `-wal`, `collection.media/`). never open the live collection for writes: copy `collection.anki2` + `collection.anki2-wal` somewhere else, sqlite `PRAGMA wal_checkpoint(TRUNCATE); PRAGMA journal_mode=DELETE;`, then use the anki python libs from `~/.local/share/AnkiProgramFiles/.venv/bin/python` (anki 25.09.2, schema 18, FSRS on, schedVer 2).

- **new-card throttle is intentional and correct**: option groups say `new/day = 9999`, but each subdeck that should trickle sets its own per-deck `new_limit` (Deck.Normal.new_limit, 1–10/day). don't "fix" the 9999s or treat the tiny reviewer count as a bug.
- **`tts` top-level deck** exists only so the TTS options are reachable from AnkiDroid; it's not study material.
- **`😴` top-level deck** is the archive for cards you don't want to delete (e.g. `😴::tertiaries`). suspended, not deleted.
- **tags are mostly noise**: imported decks carry their own tag universes and they are never curated. the only tags that matter are `leech` and the `leech_*` family. don't propose tag cleanups, don't report on 40%+ untagged notes as a problem.
- **`leech_once`** is a user-invented tag: after unsuspending a card that had previously been a `leech`, it gets `leech_once` to keep that history. `leech_*` are all user-invented.
- leech action is **suspend** (leechAction=0, threshold 6) on every option group except `pleco-export` (tag-only, threshold 8). `leech_threshold` = 6 means 6 *lapses*.
- media files prefixed `_` are not auto-deletable by design (may be referenced from templates/CSS). `check_media` reports 0 unused for that reason even when a `_` file has no literal reference in any note/model text — treat such files as safe only after checking template/CSS/other assets, not on the strength of "0 unused" alone.
- `collection.media.db2` tracks media sync state; `deleted.txt` and `media.trash/` are stray/manual artifacts, not read by Anki.
- when building audit tables, remember the DB stores deck hierarchy with `\x1f` (0x1f) and the sqlite connection needs a `unicase` collation (`con.create_collation('unicase', lambda a,b: (a.lower()>b.lower())-(a.lower()<b.lower()))`) or every `decks`/`notetypes` query fails.
