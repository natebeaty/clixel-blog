# Clixel Blog

A Hugo version of [blog.clixel.com](https://blog.clixel.com) using a lightly modified theme, [cactus](https://github.com/monkeyWzr/hugo-theme-cactus).

## Install

`brew install hugo` (0.158+)

## Dev (fires up local hugo server)

`hugo server -D` (`-D` includes drafts)

## Basics (because I have 5 minutes of memory at this point)

Edit various config in `/hugo.toml` such as theme and colortheme. Edit layouts and styles in `/themes/cactus/`. Add a new Markdown post with `hugo new posts/YYYY-MM-DD-some-title.md`. Old Tumblr URLs redirect via `aliases` in post front matter.

## Deploy (builds, then rsyncs, removing anything no longer there)

`./deploy.sh` (commit first; drafts are left out)
