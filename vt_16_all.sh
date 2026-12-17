#!/bin/sh
# Linux port of vt_16_all.bat from demo_scp4xslt
set -e
cd "$(dirname "$0")"
sh vt_16.sh TM ""
sh vt_16.sh TM PQ
sh vt_16.sh TM DoublePQ
sh vt_16.sh TMN PQ
sh vt_16.sh TMN DoublePQ
