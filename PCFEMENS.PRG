set cent off
datfech  = dtoc(date())
mesfech  = substr(datfech, -5,2)
anofech  = substr(datfech, -2,2)
totfecha = mesfech + anofech
use pcfechme index pcfechi1
reindex
seek totfecha
if ! eof()
   aviso("O fechamento mensal j  foi executado este mes.")
   close all
   set cent on
   return
endif
form_tela()
cabecalho(" Fechamento Mensal ")
datfech  = dtoc(date())
mesfech  = substr(datfech, -5,2)
anofech  = substr(datfech, -2,2)
totfech  = mesfech + anofech
mes  = val(mesfech) -1
if mes < 10
   mese  = alltrim(str(mes))
   mesfech = stuff("00",2,1,mese)
else
   mesfech=alltrim(str(mes))
endif
totfech  = mesfech + anofech
confirma("Deseja efetuar o Fechamento Mensal? <S/N>")
if wconf = "N"
   close all
   set cent on
   return
endif
rodape("Aguarde, efetuando calculos...")
select 1 
use pcprod01 index pcprodi1
select 2
use pciteven index pciteve3
reindex
select 3
use pcfemens
index on codpro to indtemp1
use pcfemens index indtemp1
select 4
use pcfechme
select 2
if recc() = 0
   aviso("Nao ha vendas a serem calculadas")
   close all
   set cent on
   return
endif
go top
wtotpro = 0
proant = 0
do while ! eof()
   rodape("Aguarde, somando vendas...")
   codigo = pciteven->cod_prod
   wquant = pciteven->qtd_prod
   select 3
   seek codigo
   if eof()
      dat  = dtoc(pciteven->dta_vend)
      mes  = substr(dat, -5,2)
      ano  = substr(dat, -2,2)
      tot  = mes + ano
      if tot=totfech
         alert(str(codpro))
         append blank
         pcfemens->codpro=codigo
         pcfemens->qtvend=wquant
         pcfemens->mesfec=totfech
         commit
      endif
   else
      dat  = dtoc(pciteven->dta_vend)
      mes  = substr(dat, -5,2)
      ano  = substr(dat, -2,2)
      tot  = mes + ano
      if tot=totfech
         alert(str(codpro))
         wquant01=pcfemens->qtvend
         pcfemens->qtvend=(wquant+wquant01)
      endif
   endif
   select 1
   seek codigo
   if mesfech = "01"
      pcprod01 -> said01 = wquant
   elseif mesfech = "02"
      pcprod01 -> said02 = wquant
   elseif mesfech = "03"
      pcprod01 -> said03 = wquant
   elseif mesfech = "04"
      pcprod01 -> said04 = wquant
   elseif mesfech = "05"
      pcprod01 -> said05 = wquant
   elseif mesfech = "06"
      pcprod01 -> said06 = wquant
   elseif mesfech = "07"
      pcprod01 -> said07 = wquant
   elseif mesfech = "08"
      pcprod01 -> said08 = wquant
   elseif mesfech = "09"
      pcprod01 -> said09 = wquant
   elseif mesfech = "10"
      pcprod01 -> said10 = wquant
   elseif mesfech = "11"
      pcprod01 -> said11 = wquant
   elseif mesfech = "12"
      pcprod01 -> said12 = wquant
   endif
   commit
   select 2
   skip
   wquant = 0
   codigo = cod_prod
enddo
select 4
append blank
pcfechme -> dtfech = totfecha
commit
set cent on
close all
erase indtemp1.ntx
return
