#!/bin/bash

set -e

if [ -z "$1" ]; then
	echo "Give file base name as argument. (ex. hello to compile hello.s)"
else
	echo "--- Compiling..."
	as -o $1.o $1.s
	gcc -no-pie -o $1 $1.o
	echo "--- Running executable:"
	echo "-----------------------"
	./$1
fi
