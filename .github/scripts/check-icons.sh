#!/usr/bin/env bash
# Check that the icons named in data/notrack/social.yaml are the SVG files in
# assets/icons. Run from the repository root.
diff --unified=0 \
    --label "icons named in data/notrack/social.yaml" \
    <(grep '^  icon: ' data/notrack/social.yaml | cut -d ' ' -f 4 | sort -u) \
    --label "files in assets/icons" \
    <(basename -s .svg assets/icons/*.svg | sort)
