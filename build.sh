#!/usr/bin/env bash
rm -rf bin
mkdir bin

odin build src/day_$1.odin -file -out:bin/day_$1

