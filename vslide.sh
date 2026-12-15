#! /bin/sh

set -ex

latexmk -lualatex

tempdir="$(mktemp -d)"
cleanup() {
	rm -rf "$tempdir"
}
trap cleanup EXIT

convert -density 720 slide.pdf -alpha remove "$tempdir/slide-%02d.png"
ffmpeg -framerate 1/2 -i "$tempdir/slide-%02d.png" -s 3840x2160 -r 60 \
	-c:v libx264 -pix_fmt yuv420p -profile:v baseline slide.mp4
