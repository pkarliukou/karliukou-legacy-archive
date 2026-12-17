: Validater & Transformater.
: Format of the call:
: vt_scp.bat %1 %1
:  xml  - %1.xml
:  dtd  - %1.dtd
:  xslt - %1%2.xsl
: -1- Testing before supercompilation.
:        result\%1%2\r_%1%2.xml - a result of the job of the xslt-interpreter.
:        result\%1%2\r_%1%2.txt - time-statistic.
: -2- First supercompilation.
:        result\r_%1%2.ref - a residual program.
: -3- Testing after the first supercompilation.
:        result\s_%1%2.xml - a result of the job 
:                                of the specialized version of the xslt-interpreter.
:        result\s_%1%2.txt - time-statistic.
: -4- Second supercompilation.
:        result\r_%1%2_2.ref - a residual program.
: -5- Testing after the second supercompilation.
:        result\s_%1%2_2.xml - a result of the job 
:                                  of the supercompiled version of the xslt-interpreter.
:        result\s_%1%2_2.txt - time-statistic.


@set TMPRES=%1%2
@set RESULT=result\%TMPRES%
@set DTD=%1.dtd
@set XML=%1.xml
@set XSLT=%1%2.xsl


MkDir %RESULT%


@echo Testing before supercompilation.

call refgo inr\XsltRef5+inr\DtdRef5+inr\XmlRef5 examples\%XSLT% inr\r5_rab.ref examples\%DTD%
copy inr\Gref.ref+inr\VT.ref+inr\r5_rab.ref inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\r_%TMPRES%.xml %RESULT%\r_%TMPRES%.txt -l32


@echo First supercompilation.

call refgo inr\XsltRef5+inr\DtdRef5+inr\XmlRef5 examples\%XSLT% inr\r5_rab.ref examples\%DTD%
copy inr\VT.ref+inr\r5_rab.ref inr\xxx.ref
call inref4 xxx
call scp4 xxx
call redund
call cgr54 %RESULT%\r_%TMPRES%.ref


@echo Testing after the first supercompilation.

copy inr\Gscp.ref+%RESULT%\r_%TMPRES%.ref,inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\s_%TMPRES%.xml %RESULT%\s_%TMPRES%.txt


@echo Second supercompilation.

copy %RESULT%\r_%TMPRES%.ref inr\xxx.ref
call mst4 Gmst
call inref4 xxx
call scp4 Gmst
call redund
call cgr54 %RESULT%\r_%TMPRES%_2.ref


@echo Testing after the second supercompilation.

copy inr\Gscp_2.ref+%RESULT%\r_%TMPRES%_2.ref,inr\xxx.ref
call refc inr\xxx
call refgo inr\xxx+inr\XmlRef5+inr\DtdRef5 examples\%DTD% examples\%XML% %RESULT%\s_%TMPRES%_2.xml %RESULT%\s_%TMPRES%_2.txt -V400

:End
