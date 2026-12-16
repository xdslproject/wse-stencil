#!/usr/bin/env bash

set -eo pipefail
L=${LLVM_BIN:+$LLVM_BIN/}
xdsl-opt -p "canonicalize,stencil-inlining,shape-inference,convert-stencil-to-ll-mlir,canonicalize" --print-op-generic |
    "${L}mlir-opt" \
        --pass-pipeline='builtin.module(convert-scf-to-cf,expand-strided-metadata,lower-affine,finalize-memref-to-llvm,convert-arith-to-llvm,convert-math-to-llvm,convert-cf-to-llvm,convert-func-to-llvm{use-bare-ptr-memref-call-conv=1},reconcile-unrealized-casts)' |
    "${L}mlir-translate" --mlir-to-llvmir
