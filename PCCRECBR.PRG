close all
boxe(07,00,21,79)
cabecalho(" Contas a Receber ")
rodape("Alt+A/E/B F2-N§Nota F3-Cliente F4-Dt Vencto Use "+chr(24)+""+chr(25)+" ESC-Fim")
select 1
Use pccrec01 index pccreci1,pccreci2,pccreci3
select 2
Use pcclie01 index pccliei1,pccliei2,pccliei3
select 3
use pccaixa1
select 3
reindex
select 1
set dele on
set softseek on
reindex
declare V1[11],V2[11],V3[11]
V1[1]="ver(NUM_NFSC)"
V1[2]="NUM_PARC"
V1[3]="COD_CLIE"
V1[4]="NOMCLIE(COD_CLIE)"
V1[5]="NUM_DUPL"
V1[6]="VAL_NFSC"
V1[7]="VAL_PARC"
V1[8]="DTA_EMIS"
V1[9]="DTA_VENC"
V1[10]="TIP_SAID"
V1[11]="OBS_NFSC"
V2[1]="9999999"
V2[2]="99"                
V2[3]="99999-9"
V2[4]="@!"
V2[5]="9999999"
V2[6]="@E 99,999.99"
V2[7]="@E 99,999.99"
V2[10]="@!"
V2[11]="@!"
V3[1]="N§ N.Fiscal"
V3[2]="Parcela"
V3[3]="Codigo do Cliente"
V3[4]="Nome do Cliente"
V3[5]="N§ Dupl."
V3[6]="Valor da N.F."
V3[7]="Valor da Parcela"
V3[8]="Dt.Emissao"
V3[9]="Dt.Vencto"
V3[10]="Tipo Saida"
V3[11]="Observa‡ao"
dbedit(08,01,20,78,V1,"pccrcbr",V2,V3,.T.)
FUNCTION pccrcbr
PARAMETERS MODO
save screen to telacrc1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      close all
      return(0)
   elseif lastkey()==286
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      else
         do pccrecal
      endif
   elseif lastkey()==274
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      else
         do pccrecex
      endif
   elseif lastkey()==304
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      elseif tip_said = "B" .or. tip_said = "T"
         aviso("Esta nao e uma nota de venda. Impossivel efetuar operacao")
      else
         do pccrecba
      endif
   elseif lastkey()==-1
      bnota()
   elseif lastkey()==-2
      bclie()
   elseif lastkey()==-3
      bdata()
   endif
   restore screen from telacrc1
   return(2)
endif
return 1

proc bnota
setcursor(1)
corvelha=setcolor()
wnota = 0
setcolor("r/r")
@ 10,34,13,45 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,34 to 13,45
@ 11,35 say " N.Fiscal "
@ 12,37 get wnota pict "9999999" valid(! empty(wnota))
read
set order to 1
seek wnota
setcursor(0)
setcolor(corvelha)
return

proc bdata
setcursor(1)
corvelha=setcolor()
wdtvenc = date()
setcolor("r/r")
@ 10,30,13,50 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,30 to 13,50
@ 11,32 say "Data de Vencimento"
@ 12,36 get wdtvenc 
read
set order to 2
seek wdtvenc
setcursor(0)
setcolor(corvelha)
return

proc bclie
setcursor(1)
corvelha=setcolor()
wcod = 0
setcolor("w+/r,n/w")
@ 10,25,13,57 box repl(chr(255),9)
@ 10,25 to 13,57                          
@ 11,28 say "    C¢digo do Cliente     "
@ 12,36 get wcod pict "99999-9" valid(! empty(wcod))
read
set order to 3
seek wcod
setcursor(0)
setcolor(corvelha)
return


func nomclie(var)
select 2
set softseek off
seek var
if ! eof()
   wnome=pcclie01->nomcli
else
   wnome=space(40)
endif
set softseek on
select 1
return wnome


func ver(var)
if var # 0
   if dta_venc = date()
      @ 21,02 say "´          Ã"
      setcolor("b/bg")
      @ 21,03 say "Vence Hoje"
      setcolor(cor)
   elseif dta_venc > date()
      @ 21,02 say "´          Ã"
      setcolor("b/bg")
      @ 21,03 say " A Vencer "
      setcolor(cor)
   elseif dta_venc < date()
      @ 21,02 say "´          Ã"
      setcolor("b/bg")
      @ 21,03 say " Vencida  "
      setcolor(cor)
   endif
else
   setcolor("b/bg")
   @ 21,02 say ""
   setcolor(cor)
endif
return num_nfsc
