#!/bin/sh
# Linux port of vt_16.bat from demo_scp4xslt (A.V. Korlyukov, 26.12.2001)
# Validater & Transformater. Testing on name16.xml
# Format of the call: vt_16.sh xml-name suffix   (extension omitted)
# Assumes vt_scp.sh for the same base name has already been run
# (residuals r_%1%2.ref and r_%1%2_2.ref are reused).

set -e
NAME="$1"
SUF="$2"
TMPRES0="${NAME}${SUF}"
TMPRES="${NAME}${SUF}16"
RESULT="result/${TMPRES0}"
DTD="${NAME}.dtd"
XML="${NAME}16.xml"
XSLT="${NAME}${SUF}.xsl"

mkdir -p "$RESULT"

echo "Testing before supercompilation."

refgo inr/XsltRef5+inr/DtdRef5+inr/XmlRef5 "examples/${XSLT}" inr/r5_rab.ref "examples/${DTD}"
cat inr/Gref.ref inr/VT.ref inr/r5_rab.ref > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/r_${TMPRES}.xml" "${RESULT}/r_${TMPRES}.txt" -l64

echo "Testing after the first supercompilation."

cat inr/Gscp.ref "${RESULT}/r_${TMPRES0}.ref" > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/s_${TMPRES}.xml" "${RESULT}/s_${TMPRES}.txt" -l64

echo "Testing after the second supercompilation."

cat inr/Gscp_2.ref "${RESULT}/r_${TMPRES0}_2.ref" > inr/xxx.ref
refc inr/xxx
refgo inr/xxx+inr/XmlRef5+inr/DtdRef5 "examples/${DTD}" "examples/${XML}" "${RESULT}/s_${TMPRES}_2.xml" "${RESULT}/s_${TMPRES}_2.txt" -V400 -l64

echo "done ${TMPRES}"
