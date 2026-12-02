#!/usr/bin/env bash
set -e
mkdir -p bin

build() {
	odin build "src/day_$1.odin" -file -out:"bin/day_$1"
}

if [[ $# -eq 0 ]]; then
	for f in src/day_*.odin; do
		n=${f#src/day_}
		build "${n%.odin}"
	done
else
	build "$1"
fi

