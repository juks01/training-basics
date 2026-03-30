#!/bin/bash

set -e

if [ ! command -v gcc >/dev/null 2>&1 ]; then
    if [ ! command -v clang >/dev/null 2>&1 ]; then
        echo "No compiler (gcc or clang) found. Please install one."
        exit 1
    else
        compiler="clang "
    fi
    exit 1
else
    compiler="gcc "
fi


srcpath="$(arch)"
binpath="bin-$(arch)"
objpath="obj-$(arch)"

if [ $# -eq 0 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo "Give assembly source filename without extension as argument."
	echo "  ex: ./compile-asm hello"
	echo "      to compile from $srcpath/hello.s"
	echo "                  to  $binpath/hello"
	echo "Architecture will be automatically detected."
elif [ ! -f $srcpath/$1.s ]; then
	echo "File $srcpath/$1.s not found."
else
	binfile="${1##*/}"
	objfile="${1##*/}.o"

	if [ ! -d $binpath ]; then
		mkdir $binpath
	fi

	if [ ! -d $objpath ]; then
		mkdir $objpath
	fi

	echo "--- Compiling..."
	as             -o $objpath/$objfile    $srcpath/$1.s
	echo "  Created object file: $objpath/$objfile  from source:  $srcpath/$1.s"
	$compiler -no-pie    -o $binpath/$binfile    $objpath/$objfile
	echo "  Created executable file: $binpath/$binfile  from source:  $objpath/$objfile"
	echo "--- Running executable:"
	echo "-----------------------"
	./$binpath/$binfile
fi
