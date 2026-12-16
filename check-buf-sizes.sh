#!/bin/sh
# check-buf-sizes.sh CSL ZDIM BUF...: fail if a host-visible buffer in CSL is
# shorter than ZDIM (the host memcpys ZDIM values per PE and would overflow it).
# stencil-shape-minimize shrinks the z buffer of kernels w/o z accesses.
csl=$1 zdim=$2
shift 2
rc=0
for b in "$@"; do
    n=$(sed -nE "s/^var $b : \[([0-9]+)\]f32 .*/\1/p" "$csl")
    if [ -z "$n" ]; then
        echo "check-buf-sizes.sh: buffer '$b' not found in $csl"; rc=1
    elif [ "$n" -lt "$zdim" ]; then
        echo "check-buf-sizes.sh: buffer '$b' has $n elements, host sends zdim=$zdim (memcpy would overflow)"; rc=1
    fi
done
exit $rc
