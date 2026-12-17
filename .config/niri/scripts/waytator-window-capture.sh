#!/usr/bin/env bash

clipboardContents=$(wl-paste)
niri msg action screenshot-window
waytator /tmp/niri-screenshot
echo $clipboardContents | wl-copy
