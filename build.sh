#!/usr/bin/env bash
rm -rf bin
mkdir bin

odin build src/day_1.odin -file -out:bin/day_1

