#!/bin/bash

set -e

if [ !$(command -v sqlite3) ]; then

    if [ $(command -v apt) ]; then
        pman="apt "
    elif [ $(command -v dnf) ]; then
        pman="dnf "
    else
        echo " - No package manager (apt/dnf) found. Please install sqlite3 manually."
        exit 1
    fi

    else
        echo " - Installing sqlite3 with $pman"
        $(pman sqlite3 -y)
fi

cd 1-begin/

db="1-begin.db"
echo " - Creating table to database file: $db"
sqlite3 1-begin.db < create-table.sql
echo " - Inserting rows to database file: $db"
sqlite3 1-begin.db < insert-rows.sql
echo " - Selecting rows from database file: $db"
sqlite3 1-begin.db < select-rows.sql


