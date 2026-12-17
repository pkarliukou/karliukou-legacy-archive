#!/bin/sh
# Linux port of vt_scp.bat from demo_scp4xslt (A.V. Korlyukov, 26.12.2001)
# Validater & Transformater.
# Format of the call: vt_scp.sh xml-name suffix   (extension omitted)
#  xml  - %1.xml ; dtd - %1.dtd ; xslt - %1%2.xsl
# -1- Testing before supercompilation.
# -2- First supercompilation.
# -3- Testing after the first supercompilation.
# -4- Second supercompilation.
# -5- Testing after the second supercompilation.

set -e
NAME="$1"
SUF="$2"
TMPRES="${NAME}${SUF}"
RESULT="result/${TMPRES}"
DTD="${NAME}.dtd"
XML="${NAME}.xml"
XSLT="${NAME}${SUF}.xsl"

mkdir -p "$RESULT"

echo "Testing before supercompilation."

refgo inr/XsltRef5+inr/DtdRef5+inr/XmlRef5 "examples/${XSLT}" inr/r5_rab.ref "examples/${DTD}"
cat inr/Gref.ref inr/VT.ref inr/r5_rab.ref > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/r_${TMPRES}.xml" "${RESULT}/r_${TMPRES}.txt" -l32


echo "First supercompilation."

refgo inr/XsltRef5+inr/DtdRef5+inr/XmlRef5 "examples/${XSLT}" inr/r5_rab.ref "examples/${DTD}"
cat inr/VT.ref inr/r5_rab.ref > inr/xxx.ref
inref4 xxx
scp4 xxx
redund
cgr54 "${RESULT}/r_${TMPRES}.ref"


echo "Testing after the first supercompilation."

cat inr/Gscp.ref "${RESULT}/r_${TMPRES}.ref" > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/s_${TMPRES}.xml" "${RESULT}/s_${TMPRES}.txt"


echo "Second supercompilation."

cp "${RESULT}/r_${TMPRES}.ref" inr/xxx.ref
mst4 Gmst
inref4 xxx
scp4 Gmst
redund
cgr54 "${RESULT}/r_${TMPRES}_2.ref"


echo "Testing after the second supercompilation."

cat inr/Gscp_2.ref "${RESULT}/r_${TMPRES}_2.ref" > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/s_${TMPRES}_2.xml" "${RESULT}/s_${TMPRES}_2.txt" -V400

echo "done ${TMPRES}"
