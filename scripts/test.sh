#!/usr/bin/env bash
set -euo pipefail

# get compiler
BENCTHC=build/bencthc
OUT=build/testOut

cd "$(dirname "$0")/.."
mkdir -p "$OUT"

# assemble runtime
as build/_deps/blibc-src/runtime/b_crt.s -o "$OUT/b_crt.o"

failures=0

for directory in bencthc/tests/*/; do 
  name=$(basename "$directory")
  expected=$(cat "$directory/expected")

  # compile testN.c
  "$BENCTHC" "$directory/$name.c" -o "$OUT/$name"

  # assemble and link
  as "$OUT/$name.s" -o "$OUT/$name.o"
  ld "$OUT/b_crt.o" "$OUT/$name.o" -o "$OUT/$name"

  # run and get exit code 
  code=0
  "$OUT/$name" || code=$? # avoid the set -e at the beginning

  # check code 
  if [ "$code" -eq "$expected" ]; then 
    echo "PASS $name"
  else
    echo "FAIL $name (expected $expected, got $code)"
    failures=$((failures + 1))
  fi 
done 

[ "$failures" -eq 0 ]
