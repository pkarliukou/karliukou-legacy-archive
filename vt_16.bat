: Validater & Transformater. Testing on name16.xml
: Format of the call:
: vt_16.bat %1 %1
:  xml  - %1.xml
:  dtd  - %1.dtd
:  xslt - %1%2.xsl
: -1- Testing before supercompilation.
:        result\%1%2\r_%1%216.xml - a result of the job of the xslt-interpreter.
:        result\%1%2\r_%1%216.txt - time-statistic.
: -2- Testing after the first supercompilation.
:        result\s_%1%216.xml - a result of the job 
:                                of the specialized version of the xslt-interpreter.
:        result\s_%1%216.txt - time-statistic.
: -5- Testing after the second supercompilation.
:        result\s_%1%216_2.xml - a result of the job 
:                                  of the supercompiled version of the xslt-interpreter.
:        result\s_%1%216_2.txt - time-statistic.
@set TMPRES0=%1%2
@set TMPRES=%1%216
@set RESULT=result\%TMPRES0%
@set DTD=%1.dtd
@set XML=%116.xml
@set XSLT=%1%2.xsl


MkDir %RESULT%


@echo Testing before supercompilation.

call refgo inr\XsltRef5+inr\DtdRef5+inr\XmlRef5 examples\%XSLT% inr\r5_rab.ref examples\%DTD%
copy inr\Gref.ref+inr\VT.ref+inr\r5_rab.ref inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\r_%TMPRES%.xml %RESULT%\r_%TMPRES%.txt -l32

@echo Testing after the first supercompilation.

copy inr\Gscp.ref+%RESULT%\r_%TMPRES0%.ref,inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\s_%TMPRES%.xml %RESULT%\s_%TMPRES%.txt

@echo Testing after the second supercompilation.

copy inr\Gscp_2.ref+%RESULT%\r_%TMPRES0%_2.ref,inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\s_%TMPRES%_2.xml %RESULT%\s_%TMPRES%_2.txt -V400


