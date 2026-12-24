#!/bin/sh
# A kernel update writes a fresh DTB: add the flashlight again
/usr/libexec/cheip/riva-torch-dtb || true
exit 0
