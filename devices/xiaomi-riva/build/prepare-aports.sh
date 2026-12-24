#!/bin/sh
# Adds our kernel patches to linux-postmarketos-qcom-msm89x7 in a pmaports clone.
#   prepare-aports.sh <pmaports-dir> <repo-dir>
set -eu
K="$1/device/testing/linux-postmarketos-qcom-msm89x7"
cp "$2"/devices/xiaomi-riva/kernel/*.patch "$K/"
python3 - "$K" <<'PY'
import glob, os, re, sys
k = sys.argv[1]
a = k + "/APKBUILD"
t = open(a).read()
names = "".join("\t%s\n" % os.path.basename(p) for p in sorted(glob.glob(k + "/[0-9]*.patch")))
t, n = re.subn(r"^pkgrel=(\d+)", lambda m: "pkgrel=%d" % (int(m[1]) + 100), t, count=1, flags=re.M)
t, s = re.subn(r'(^source="[^"]*?)(")', lambda m: m[1] + names + m[2], t, count=1, flags=re.S | re.M)
assert n == 1 and s == 1 and names, "APKBUILD changed shape"
open(a, "w").write(t)
PY
grep -A6 '^source=' "$K/APKBUILD"
