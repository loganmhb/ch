#!/usr/bin/env bash

# Count non-comment chars
echo $(grep -Ev '^/|^$' ${1:-ch.k} | sed 's/^[[:space:]]*//' | wc -c) characters, ignoring comments and empty lines.
