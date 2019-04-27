#!/usr/bin/env bash

# Count non-comment chars
echo $(egrep -v '^\/|^$' ch.k | wc -c) characters, ignoring comments and empty lines.
