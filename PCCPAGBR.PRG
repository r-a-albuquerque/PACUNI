boxe(07,00,21,79)
cabecalho(" Contas a Pagar ")
rodape("Alt+I/A/E/B F2-N§Nota F3-Forn. F4-Dt Vencto Use "+chr(24)+""+chr(25)+" ESC-Fim")
select 1
Use pccpag01 index pccpagi1,pccpagi2,pccpagi3
reindex
select 2
Use pcforn01 index pcforni1,pcforni2
select 3
use pcpgefe1
select 3
reindex
select 1
set dele on
set softseek on
declare V1[11],V2[11],V3[11]
V1[1]="ver(NUM_NFSC)"
V1[2]="NUM_PARC"
V1[3]="CGC_FORN"
V1[4]="RAZFORN(CGC_FORN,1)"
V1[5]="NUM_DUPL"
V1[6]="VAL_NFSC"
V1[7]="VAL_PARC"
V1[8]="DTA_ENTR"
V1[9]="DTA_VENC"
V1[10]="TIP_ENTR"
V1[11]="OBS_NFSC"
V2[1]="9999999"
V2[2]="99"                
V2[3]="@R 99.999.999/9999-99"            
v2[4]="@!"
V2[5]="9999999"
V2[6]="@E 99,999.99"
V2[7]="@E 99,999.99"
V2[10]="@!"
V2[11]="@!"
V3[1]="N§ N.Fiscal"
V3[2]="Parcela"
V3[3]="CGC do Fornecedor"
V3[4]="Razao Social"
V3[5]="N§ Dupl."
V3[6]="Valor da N.F."
V3[7]="Valor da Parcela"
V3[8]="Dt.Entrada"
V3[9]="Dt.Vencto"
V3[10]="Tipo Entr."
V3[11]="Observa‡ao"
limpakey()
dbedit(08,01,20,78,V1,"pccpgbr",V2,V3,.T.)
FUNCTION pccpgbr
PARAMETERS MODO
save screen to telacpg1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      dbcloseall()
      return(0)
   elseif lastkey()==279
      do pccpagin
   elseif lastkey()==286
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      else
         do pccpagal
      endif
   elseif lastkey()==274
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      else
         do pccpagex
      endif
   elseif lastkey()==304
      if num_nfsc = 0
         aviso("Impossivel efetuar operacao")
      elseif tip_entr = "B" 
         aviso("Esta nao e uma nota de compra. Impossivel efetuar operacao")
      else
         do pccpagba
      endif
   elseif lastkey()==-1
      buscnota()
   elseif lastkey()==-2
      buscforn()
   elseif lastkey()==-3
      buscdata()
   endif
   restore screen from telacpg1
   return(2)
endif
return 1

proc buscnota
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

proc buscdata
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

proc buscforn
setcursor(1)
corvelha=setcolor()
wcgc = space(14)
setcolor("w+/r,n/w")
@ 10,25,13,57 box repl(chr(255),9)
@ 10,25 to 13,57                          
@ 11,28 say "    C.G.C. do Fornecedor    "
@ 12,33 get wcgc pict "@R 99.999.999/9999-99" valid(! empty(wcgc))
read
set order to 3
seek wcgc
setcursor(0)
setcolor(corvelha)
return

func razforn(var,selec)
select 2
set softseek off
seek var
if ! eof()
   wrazao=pcforn01->razfor
else
   wrazao=space(40)
endif
set softseek on
select 1
return wrazao


proc limpakey
keyboard Chr(255)
InKey()
return .T.

