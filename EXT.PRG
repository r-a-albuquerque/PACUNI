cls
wval=0
@ 10,10 say "Valor...:" get wval pict "@E 9,999,999.99"
read
extens(wval)
function extens
para numero

N01='UM '
N02='DOIS '
N03='TRES '
N04='QUATRO '
N05='CINCO '
N06='SEIS '
N07='SETE '
N08='OITO '
N09='NOVE '
N00=' '
N10='DEZ '
N11='ONZE '
N12='DOZE '
N13='TREZE '
N14='CATORZE '
N15='QUINZE '
N16='DEZESSEIS '
N17='DEZESSETE '
N18='DEZOITO '
N19='DEZENOVE '
N20='VINTE '
N30='TRINTA '
N40='QUARENTA '
N50='CINQUENTA '
N60='SESSENTA '
N70='SETENTA '
N80='OITENTA '
N90='NOVENTA '
N000=' '
N100='CENTO '
N200='DUZENTOS '
N300='TREZENTOS '
N400='QUATROCENTOS '
N500='QUINHENTOS '
N600='SEISCENTOS '
N700='SETECENTOS '
N800='OITOCENTOS '
N900='NOVECENTOS '
MIL='MIL '
MILHAO='MILHAO '
MILHOES='MILHOES '
MOEDA='REAIS '
MOEDA1='REAL '
CENTAVO='CENTAVO '
CENTAVOS='CENTAVOS '
NUMERO1=STR(NUMERO,13,2)
CENTS=STR((NUMERO-INT(NUMERO))*100,2)
NUMERO=INT(NUMERO)
CONTADOR = 1
P1=SUBSTR(NUMERO1,2,3)
P2=SUBSTR(NUMERO1,5,3)
P3=SUBSTR(NUMERO1,8,3)
P4=CENTS
STORE ' ' TO TEXTO1,TEXTO2,TEXTO3,TEXTO4,LINHA1,LINHA2,LINHA3
IF VAL(P1)>0
   STATUS1=IIF(VAL(P1)>1,'2','1')
ELSE
   STATUS1='0' 
ENDIF
DO WHILE CONTADOR <=4
   ITEM=STR(CONTADOR,1)
   GRUPO='P'+STR(CONTADOR,1)
   EXTENSO=IIF(&GRUPO='000','',LTRIM(&GRUPO))
   DO CASE
      CASE LEN(EXTENSO)=3
           IF EXTENSO='100'
              TEXTO&ITEM=TEXTO&ITEM+'CEM '
              CONTADOR=CONTADOR+1
              loop
           ENDIF
           IF RIGHT(EXTENSO,2)='00'
              TAB='N'+SUBSTR(EXTENSO,1,1)+'00'
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              CONTADOR=CONTADOR+1
              LOOP
           ENDIF
           TAB='N'+LEFT(EXTENSO,1)+'00'
           TEXTO&ITEM=&TAB+'E '
           DEZENA=VAL(RIGHT(EXTENSO,2))
           IF DEZENA<20
              TAB='N'+RIGHT(EXTENSO,2)
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              CONTADOR=CONTADOR+1
              LOOP
           ELSE
              TAB='N'+SUBSTR(EXTENSO,2,1)+'0'
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              TAB='N0'+RIGHT(EXTENSO,1)
              UNIDADE=VAL(RIGHT(EXTENSO,1))
              IF UNIDADE>0
                 TEXTO&ITEM=TEXTO&ITEM +IIF(VAL(EXTENSO)>10,'E ','')
              ENDIF
              TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
           ENDIF
      CASE LEN(EXTENSO)=2
           DEZENA=VAL(RIGHT(EXTENSO,2))
           IF DEZENA<20
              TAB='N'+RIGHT(EXTENSO,2)
    	      TEXTO&ITEM=TEXTO&ITEM+&TAB
	      CONTADOR=CONTADOR+1
	      LOOP
           ELSE
	      TAB='N'+SUBSTR(EXTENSO,1,1)+'0'
	      TEXTO&ITEM=TEXTO&ITEM+&TAB
	      TAB='N0'+RIGHT(EXTENSO,1)
	      UNIDADE1=VAL(RIGHT(EXTENSO,1))
	      IF UNIDADE1>0
	         TEXTO&ITEM=TEXTO&ITEM+'E '
	      ENDIF
	      TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
	   ENDIF
      CASE LEN(EXTENSO)=1
	   TAB='N0'+RIGHT(EXTENSO,1)
	   TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
      OTHERWISE
           TEXTO&ITEM=' '
   ENDCASE
   CONTADOR=CONTADOR+1		           
ENDDO
IF VAL(P1+P2+P3)=0 .AND. VAL(P4)#0
   FINAL=TEXTO4+(IIF(VAL(P4)=1,CENTAVO,CENTAVOS))
ENDIF
FINAL=IIF(LEN(TEXTO1)=0,'',TEXTO1+IIF(STATUS1='1',MILHAO,IIF(STATUS1='2',MILHOES,'')))+IIF(EMPTY(TEXTO2),'',TEXTO2+MIL)+TEXTO3+IIF(VAL(P2+P3)=0,'DE ','')
FINAL=FINAL+IIF(VAL(P1+P2+P3)=0,'',IIF(VAL(P1+P2+P3)=1,MOEDA1,MOEDA))
FINAL=FINAL+IIF(VAL(P4)=0,'',IIF(VAL(P1+P2+P3)=0,'','E ')+TEXTO4+(IIF(VAL(P4)=1,CENTAVO,CENTAVOS)))
alert(final)
 ********************************** AJUSTA EXTENSO***************************
LINHA=80
TEXTO1=FINAL
PINICIAL=1
PFINAL=LINHA
TESTE=.T.
ITEM='1'
IF LEN(TEXTO&ITEM)>LINHA
   DO WHILE VAL(ITEM)<=3
      DO WHILE PFINAL<LEN(TEXTO&ITEM)
         BRANCO=SUBSTR(TEXTO&ITEM,PFINAL,1)
	 IF BRANCO <> ' '
	    PFINAL=PFINAL-1
	    LOOP
	 ELSE
	    EXIT
	 ENDIF
      ENDDO
      LINHA&ITEM=LEFT(TEXTO&ITEM,PFINAL)
      ITEMV=ITEM
      ITEM=STR(VAL(ITEM)+1,1)
      TEXTO&ITEM=RIGHT(TEXTO&ITEMV,LEN(TEXTO&ITEMV)-PFINAL)
    ENDDO
ELSE
    LINHA1=FINAL
ENDIF
LINHA1=LINHA1+REPL('',LINHA-LEN(LINHA1))
LINHA2=LINHA2+REPL('',LINHA-LEN(LINHA2))
LINHA3=LINHA3+REPL('',LINHA-LEN(LINHA3))
retu(linha1+linha2+linha3)
alert(final)
alert(linha1)
alert(linha2)
alert(linha3)

********************************** EXTENSO de DATA ****************************
function extdat
para venci
declare mes[12]
mes[01]='Janeiro '
mes[02]='Fevereiro '
mes[03]='Marco '
mes[04]='Abril '
mes[05]='Maio '
mes[06]='Junho '
mes[07]='Julho '
mes[08]='Agosto '
mes[09]='Setembro '
mes[10]='Outubro '
mes[11]='Novembro '
mes[12]='Dezembro '
dat=dtoc(venci)
data=substr(dat,4,2)
extedata=substr(data,1,2)+' de '+mes[&data]+'de 19'+substr(data,7,2)
mesa=mes[&data]+[de ]+str(year(date()))
retu(mesa)
