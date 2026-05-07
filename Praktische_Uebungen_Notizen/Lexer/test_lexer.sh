#!/bin/bash

# Build
stack build :toTokens

# Alle .c-Dateien nacheinander lexen
for file in ./Examples/*.c; do
    echo "Lexing $file:"
    if [ -f "$file" ]; then
        stack exec toTokens -- "$file"
    fi
done
