# reMarkable 2 sync

Push plans from the laptop to a reMarkable 2 tablet.

reMarkable replaced their cloud platform in 2025: the old public API
(`eu.cloud.remarkable.com`, `document.cloud.remarkable.com`,
`my.remarkable.com/new`) is gone entirely. The new platform
(`api.rmcloud.com` + Auth0) is supported by the actively maintained
[ddvk/rmapi](https://github.com/ddvk/rmapi) CLI, which this setup uses.

## Files

- `pair` — one-time pairing: exchange an 8-char code for persistent tokens
- `send-plan` — one-shot pipeline: `plan.md → PDF (pandoc/pdflatex) → tablet`

`rmapi` binary: `~/.local/bin/rmapi` (installed from the latest
[release](https://github.com/ddvk/rmapi/releases)). Tokens:
`~/Library/Application Support/rmapi/rmapi.conf` (auto-created at pairing —
outside this repo, so nothing secret gets committed).

## One-time setup

1. Install pandoc (PDF rendering):
   ```
   brew install pandoc
   ```
2. Pair with your tablet's reMarkable account:
   ```
   cd ~/Documents/subl-settings/remarkable
   ./pair
   ```
   It prompts for the 8-character code shown at
   https://my.remarkable.com/device/desktop/connect

## Daily use

```
# Send a plan (destination defaults to /Plans, created if needed)
./send-plan ~/Documents/plans/trip.md

# Into a Plans subfolder, with a custom display name
./send-plan outline.md --name "Q4 OKRs" --folder "Plans/Work"

# PDFs pass straight through
./send-plan report.pdf
```

**Safety:** the destination is pinned to `/Plans` (or a subfolder). The
script refuses to write anywhere else on the tablet, so it cannot touch
existing notebooks or folders.

The tablet picks up new documents via cloud sync within a few seconds
(when connected to Wi-Fi and awake).

## Direct rmapi usage

`rmapi` is a full cloud client, handy for checking/cleaning up from the
laptop:

```
~/.local/bin/rmapi ls /            # list everything
~/.local/bin/rmapi ls /Plans       # list a folder
~/.local/bin/rmapi rm /Plans/Old   # delete a document
~/.local/bin/rmapi reset           # unpair (then re-run ./pair)
```

## Notes

- `rmapi` uploads PDF/EPUB/.rm/.rmdoc/.zip; `send-plan` renders markdown
  to PDF first.
- If `~/.local/bin` isn't on your PATH, either add it or set
  `RMAPI_BIN=/path/to/rmapi` — the scripts locate the binary themselves.
- To upgrade rmapi later: download the newest release from the GitHub
  page above and replace `~/.local/bin/rmapi`.
