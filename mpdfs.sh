#!/bin/bash
mkdir -p "$HOME/archive"
find "$HOME/Downloads" -name "*.pdf" -exec mv {} "$HOME/archive/" \;
