# trim ✂️

Cut a clip out of a YouTube, Twitch, Vimeo or X link (or anything else
[yt-dlp](https://github.com/yt-dlp/yt-dlp) understands) **without downloading the whole
video**. Made for videographers who need a five-second sample, not a four-gigabyte movie.

```sh
trim 1:23 2:05                               # clip from the link you last copied
trim 0:10 0:40 funny.mp4 https://youtu.be/…  # a given link, a given file name
trim 2 5 cut.mp4 talk.mov                    # a video you already have
trim 0:10 0:40 --louder 6                    # clip it and make it 6 dB louder
trim louder quiet.mp4 6                      # just make a video louder
```

- Only the part you ask for is downloaded, so clips from three-hour streams take seconds.
- Clips never overwrite each other: `clip.mp4`, `clip-2.mp4`, `clip-3.mp4`…
- Works on **macOS, Linux and Android** (in [Termux](https://termux.dev)). The copied
  link comes from your clipboard (`pbpaste`, `termux-clipboard-get`, `wl-paste` or `xclip`).

## Install

You need `ffmpeg`, `yt-dlp` and `curl`.

```sh
# macOS
brew install ffmpeg yt-dlp
# Termux (Android); also install the Termux:API app for the clipboard
pkg install ffmpeg python termux-api && pip install yt-dlp && termux-setup-storage
# Debian/Ubuntu
sudo apt install ffmpeg curl && pipx install yt-dlp

git clone https://github.com/Paul-Joshy/trim && cd trim && ./install.sh
```

`install.sh` links `trim` (and `louder`, a shortcut for `trim louder`) into `~/.local/bin`
(or `$PREFIX/bin` in Termux).

## Settings (optional)

`~/.config/trim/config`:

```sh
TRIM_DIR=~/Videos/clips    # where clips go (default: ~/Videos, or Movies on Android)
```

### Send every clip to Immich

If you run [Immich](https://immich.app), `trim` can upload each clip to an album, so your
phone's and computer's clips end up in one place. Make an API key (Account Settings → API
Keys) with only `asset.upload`, `album.read` and `albumAsset.create`, and put it in
`~/.config/trim/immich` (`chmod 600` it):

```sh
IMMICH_URL=http://your-server:2283
IMMICH_KEY=your-key
IMMICH_ALBUM=the-album-id   # from the album's URL
```

If the server can't be reached, the clip just stays on your device.

## When a link stops working

Sites change often. Update yt-dlp (`brew upgrade yt-dlp`, `pip install -U yt-dlp` or
`yt-dlp -U`) and try again.

## Please be nice

Use clips the way the law where you live allows (short samples, commentary, your own
footage) and credit the people who made them.

## License

MIT
