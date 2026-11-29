#!/bin/bash
set -euo pipefail

# SWIG 4.5 no longer defines PyString_FromString. Upstream commit fb518ff, drop this with the first release that has it.
sed -i 's/PyString_FromString/PyUnicode_FromString/g' src/selinuxswig_python.i

args=(PREFIX="$PREFIX" LIBDIR="$PREFIX/lib" SHLIBDIR="$PREFIX/lib" CC="$CC" AR="$AR" RANLIB="$RANLIB" PYTHON="$PYTHON")
make -j "${CPU_COUNT:-2}" "${args[@]}" all
make "${args[@]}" pywrap
make "${args[@]}" install install-pywrap
