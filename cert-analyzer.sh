#!/bin/bash

for i in /<YourPath>/*; do
    result=$(openssl x509 -in "$i" -text -noout 2>/dev/null | grep "$1")

    if [[ -n "$result" ]]; then
        echo "File: $(basename "$i")"
        echo "$result"
        echo "------------------------"
    fi
done
