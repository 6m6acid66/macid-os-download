#!/bin/sh
set -eu

cd "$(dirname "$0")"
ALPINE="${ALPINE:-3.22}"
OUT="$PWD/out"
mkdir -p "$OUT"
rm -rf "$PWD/.mkimage-work"

if docker run --rm \
	-e ALPINE="$ALPINE" \
	-v "$PWD:/work" \
	-w /work \
	alpine:"$ALPINE" \
	sh -eux -c '
		apk update
		apk add --no-cache abuild apk-tools alpine-conf busybox fakeroot syslinux xorriso
		apk add --no-cache mtools squashfs-tools grub-efi grub-bios git bash doas
		rm -rf /tmp/aports
		git clone --depth 1 --branch "${ALPINE}-stable" https://github.com/alpinelinux/aports.git /tmp/aports
		mkdir -p "$HOME/.mkimage"
		cp /work/scripts/mkimg.macid.sh "$HOME/.mkimage/"
		chmod +x /work/scripts/apkovl.sh
		cd /tmp/aports/scripts
		./mkimage.sh \
			--tag "macid-${ALPINE}" \
			--outdir /work/out \
			--workdir /work/.mkimage-work \
			--arch x86_64 \
			--repository "https://dl-cdn.alpinelinux.org/alpine/v${ALPINE}/main" \
			--repository "https://dl-cdn.alpinelinux.org/alpine/v${ALPINE}/community" \
			--hostkeys \
			--profile macid
	' >"$OUT/build.log" 2>&1
then
	:
else
	tail -100 "$OUT/build.log" >&2
	exit 1
fi

ISO=$(find "$OUT" -maxdepth 1 -type f -name '*.iso' | sort | tail -1)
if [ -z "$ISO" ]; then
	echo "Build did not create an ISO" >&2
	exit 1
fi
mv "$ISO" "$OUT/macid_os-x86_64.iso"
ls -lh "$OUT/macid_os-x86_64.iso"
