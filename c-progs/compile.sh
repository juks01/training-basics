#!/bin/bash

set -e

if [ $(command -v gcc) ]; then
    compiler="gcc "
elif [ $(command -v clang) ]; then
    compiler="clang "
else
    echo "No compiler (gcc/clang) found. Please install one."
    exit 1
fi

binpath="bin-$(arch)"
objpath="obj-$(arch)"

if [ $# -eq 0 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo "Give C source full filepath without extension as argument."
	echo "  ex: ./compile hello-world/hello"
	echo "      to compile from hello-world/hello.c"
	echo "                  to  $binpath/hello"
	echo "Architecture will be automatically detected."
elif [ ! -f $1.c ]; then
	echo "File $1.c not found."
else
	binfile="${1##*/}"

	if [ ! -d $binpath ]; then
		mkdir $binpath
	fi

	echo "--- Compiling..."
	# Argument -no-pie is needed because of some Ubuntu thingy(?)
	$compiler -Wall -Wextra -no-pie    -o $binpath/$binfile    $1.c
	echo "  Created executable file: $binpath/$binfile  from source:  $1.c"
	echo "--- Running executable:"
	echo "-----------------------"
	./$binpath/$binfile
fi
