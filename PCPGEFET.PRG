boxe(07,00,21,79)
cabecalho(" Pagamentos Efetuados ")
rodape("Alt+Exclui F2-N§Nota F3-Forn. F4-Dt Pagto  Use "+chr(24)+""+chr(25)+" ESC-Fim")
set dele on
set softseek on
select 1
Use pcpgefe1 index pcpgefi1,pcpgefi2,pcpgefi3
select 2
use pcforn01 index pcforni1
select 1
reindex
declare V1[13],V2[13],V3[13]
V1[1]="NUM_NFSC"
V1[2]="NUM_PARC"
V1[3]="CGC_FORN"
V1[4]="RAZFORN(CGC_FORN,1)"
V1[5]="NUM_DUPL"
V1[6]="VAL_NFSC"
V1[7]="VAL_PARC"
V1[8]="VAL_PAGO"
V1[9]="DTA_ENTR"
V1[10]="DTA_VENC"
V1[11]="DTA_PAGT"
V1[12]="TIP_ENTR"
V1[13]="OBS_NFSC"
V2[1]="9999999"
V2[2]="9"                
V2[3]="@R 99.999.999/9999-99"            
V2[4]="@!"
V2[5]="9999999"
V2[6]="@E 99,999.99"
V2[7]="@E 99,999.99"
V2[8]="@E 99,999.99"
V2[12]="@!"
V2[13]="@!"
V3[1]="N§ N.Fiscal"
V3[2]="Parcela"
V3[3]="CGC do Fornecedor"
V3[4]="Razao Social"
V3[5]="N§ Dupl."
V3[6]="Valor da N.F."
V3[7]="Valor da Parcela"
V3[8]="Valor Pago"
V3[9]="Dt.Entrada"
V3[10]="Dt.Vencto"
V3[11]="Dt.Pagto"
V3[12]="Tipo Entr."
V3[13]="Observa‡ao"
dbedit(08,01,20,78,V1,"pcpgefe",V2,V3,.T.)
FUNCTION pcpgefe
PARAMETERS MODO
save screen to telacpg1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      close data
      return(0)
   elseif lastkey()==274
      if num_nfsc=0
         aviso("Impossivel efetuar operacao")
      else
         exclui()
      endif
   elseif lastkey()==-1
      buscnf()
   elseif lastkey()==-2
      buscfo()
   elseif lastkey()==-3
      buscdt()
   endif
   restore screen from telacpg1
   return(2)
endif
return 1

proc buscnf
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

proc buscdt
setcursor(1)
corvelha=setcolor()
wdtpagt = date()
setcolor("r/r")
@ 10,30,13,50 box repl(chr(219),9)
setcolor("w+/r,n/w")
@ 10,30 to 13,50
@ 11,32 say "Data de Pagamento"
@ 12,36 get wdtpagt 
read
set order to 2
seek wdtpagt
setcursor(0)
setcolor(corvelha)
return

proc buscfo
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

proc exclui
boxe(07,00,21,79)
cabecalho(" Contas Pagas - Exclusao ")
setcolor(cor)
@ 08,01 say "Fornecedor..........:"
@ 09,01 say "N§ Nota  Fiscal.....:" 
@ 10,01 say "Parcela.............:"
@ 11,01 say "Data da Entrada.....:" 
@ 12,01 say "Data do Vencimento..:" 
@ 13,01 say "Data do Pagamento...:"
@ 14,01 say "Valor da Nota Fiscal:"
@ 15,01 say "Valor da Parcela....:" 
@ 16,01 say "Valor Pago..........:"
@ 17,01 say "N§ Duplicata........:"
@ 18,01 say "Compra/Bonif/Despesa:" 
@ 19,01 say "Observa‡oes.........:" 
set color to gr+/b
@ 08,23 say pcpgefe1 -> cgc_forn pict "@R 99.999.999/9999-99"
wcgc = cgc_forn
select 2
seek wcgc
@ 08,42 say pcforn01 -> razfor pict "@!S36"
select 1
@ 09,23 say pcpgefe1-> num_nfsc pict "9999999" 
@ 10,23 say pcpgefe1-> num_parc pict "9"
@ 11,23 say pcpgefe1 -> dta_entr
@ 12,23 say pcpgefe1 -> dta_venc
@ 13,23 say pcpgefe1 -> dta_pagt
@ 14,23 say pcpgefe1 -> val_nfsc pict "@E 99,999.99"
@ 15,23 say pcpgefe1 -> val_parc pict "@E 99,999.99" 
@ 16,23 say pcpgefe1 -> val_pago pict "@E 99,999.99"
@ 17,23 say pcpgefe1 -> num_dupl pict "9999999"
@ 18,23 say pcpgefe1 -> tip_entr pict "!" 
@ 19,23 say pcpgefe1 -> obs_nfsc pict "@!"
setcolor(cor)
confirma("Confirma Exclusao? <S/N>")
if wconf = "S"
   aguarde(" Aguarde, organizando arquivos... ")
   delete
endif
setcursor(0)
setcolor(cor)
return


