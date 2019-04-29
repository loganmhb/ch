#!/usr/bin/env bash

# Count non-comment chars
echo $(egrep -v '^\/|^$' ch.k | sed 's/^[[:space:]]*//' | wc -c) characters, ignoring comments and empty lines.
