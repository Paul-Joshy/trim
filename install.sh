#!/bin/sh
# Link trim (and louder) into your PATH.
set -e
here=$(cd "$(dirname "$0")" && pwd)
if [ -n "$PREFIX" ] && [ -d "$PREFIX/bin" ] && [ -w "$PREFIX/bin" ]; then bin="$PREFIX/bin"; else bin="$HOME/.local/bin"; fi
mkdir -p "$bin"
ln -sf "$here/trim" "$bin/trim"
printf '#!/bin/sh\nexec trim louder "$@"\n' > "$bin/louder"; chmod +x "$bin/louder"
for c in ffmpeg yt-dlp curl; do command -v "$c" >/dev/null || echo "note: $c isn't installed yet"; done
echo "Installed trim and louder in $bin"
