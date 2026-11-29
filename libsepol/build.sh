#!/bin/bash
set -euo pipefail

args=(PREFIX="$PREFIX" LIBDIR="$PREFIX/lib" SHLIBDIR="$PREFIX/lib" CC="$CC" AR="$AR" RANLIB="$RANLIB")
make -j "${CPU_COUNT:-2}" "${args[@]}"
make "${args[@]}" install
