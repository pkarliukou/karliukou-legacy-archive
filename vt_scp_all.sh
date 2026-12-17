#!/bin/sh
# Linux port of vt_scp_all.bat from demo_scp4xslt
set -e
cd "$(dirname "$0")"
sh vt_scp.sh TM ""
sh vt_scp.sh TM PQ
sh vt_scp.sh TM DoublePQ
sh vt_scp.sh TMN PQ
sh vt_scp.sh TMN DoublePQ
