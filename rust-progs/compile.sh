#!/bin/bash

set -e

if [ $(command -v cargo) ]; then
    compiler="cargo "
else
    echo " Cargo is not installed."
    echo " \"Cargo is the Rust package manager. Cargo downloads your Rust package’s dependencies, compiles your packages, makes distributable packages, and uploads them to crates.io, the Rust community’s package registry.\""
    exit 1
fi

if [ $# -eq 0 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo "Give Rust project folder name (ex. hello_world)"
	echo "  ex: ./compile hello-world"
	echo "      to compile from hello_world/src/"
	echo "                  to  hello_world/target/debug/hello_world"
elif [ ! -f $1/src/main.rs ]; then
	echo "File $1/src/main.rs not found."
else
	cd $1
	echo "--- Compiling..."
	cargo run
	echo "  Created executable file: $1/target/debug/$1"
	echo "-----------------------"
fi
