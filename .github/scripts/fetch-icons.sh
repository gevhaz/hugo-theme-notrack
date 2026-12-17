#!/usr/bin/env bash
# Download the icons that data/notrack/social.yaml names but assets/icons doesn't
# have, from Font Awesome Free. Run from the repository root.
version=7.3.1
status=0
for name in $(grep '^  icon: ' data/notrack/social.yaml | cut -d ' ' -f 4 | sort -u); do
    [ -e "assets/icons/$name.svg" ] && continue
    for style in brands solid regular; do
        url="https://raw.githubusercontent.com/FortAwesome/Font-Awesome/$version/svgs/$style/$name.svg"
        if curl -sfo "assets/icons/$name.svg" "$url"; then
            echo "$name: $style"
            continue 2
        fi
    done
    echo "$name: not in Font Awesome Free $version" >&2
    status=1
done
exit $status
