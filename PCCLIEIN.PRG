boxe(07,00,21,79)
cabecalho(" Cadastro de Clientes - Inclusao ")
set softseek off
ordemind=dbsetorder()
Do while lastkey() # 27
   store 0 to wcodcli,wfoncli
   setcursor(1)
   wcgccli= space(14)
   winscli= space(14)
   wnomcli= space(35)
   wendcli= space(30)
   wBAIcli= space(20)
   wmuncli= space(20)
   wcepcli= space(09)
   westcli= space(02)
   wconcli= space(20)
   rodape("ESC-Fim")
   @ 09,08 say "Codigo do Cliente...:" get wcodcli pict "99999" valid (! empty(wcodcli))
   read
   var = wcodcli
   converte(var)
   seek wcodcli
   if lastkey()==27
      set curs off
      clear
      exit
   endif
   if eof()
      @ 10,08 say "Nome/Razao Social...:" get wnomcli pict "@!"
      @ 11,08 say "C.G.C. .............:" get wcgccli pict "@R 99.999.999/9999-99" valid(dig_cgc(wcgccli,.t.))
      @ 12,08 say "Inscri‡ao Estadual..:" get winscli pict "999.999.999.999" 
      @ 13,08 say "Endereco ...........:" get wendcli pict "@!"
      @ 14,08 say "Bairro..............:" get wBAIcli pict "@!"
      @ 15,08 say "Municipio...........:" get wmuncli pict "@!"
      @ 16,08 say "Estado .............:" get westcli pict "@!"
      @ 17,08 say "Fone ...............:" get wfoncli pict "(##99) 9999-9999"
      @ 18,08 say "CEP ................:" get wcepcli pict "99999-999"
      @ 19,08 say "Nome do Contato.....:" get wconcli pict "@!"
      read
      if lastkey() ==27
         set curs off
         clear
         exit
      endif
      confirma("Confirma Inclusao? <S/N>")
      @ 09,08 clear to 19,78
      if wconf = "S"
         append blank
         pcclie01 -> codcli  = wcodcli
         pcclie01 -> cgccli  = wcgccli
         pcclie01 -> inscli  = winscli
         pcclie01 -> nomcli  = wnomcli
         pcclie01 -> endcli  = wendcli
         pcclie01 -> BAIcli  = wBAIcli
         pcclie01 -> muncli  = wmuncli
         pcclie01 -> estcli  = westcli
         pcclie01 -> foncli  = wfoncli
         pcclie01 -> cepcli  = wcepcli
         pcclie01 -> concli  = wconcli
         commit
      endif
   else
      aviso(" Cliente ja Cadastrado ")
   endif
   aguarde(" Aguarde, organizando arquivos... ")
enddo
dbsetorder(ordemind)
set softseek on
setcursor(0)
clear
return

proc proxclie
clear gets
use siste06
set index to indcli01
save screen to procli
set color to r/r
for mlin = 11 to 14
  for mcol = 25 to 55
      @ mlin,mcol say chr(219)
  next mcol
next mlin
set color to w+/r
wcli_livre = 1
@ 11,25 to 14,55 doub
@ 12,26 say "  Procurar a partir de :   "
@ 13,36 get wcli_livre pict "9999"                                        
read
go top
do while .t.
   seek strzero(wcli_livre,4)
   if eof()
      wcodcli = wcli_livre
      exit
   else
      wcli_livre = wcli_livre +1
      skip
   endif
enddo
tone(900)
clear
set color to gr+/b,n/w,,,b/bg
restore screen from procli
return


func converte(var)
cod = str(var)
par1 = substr(cod,-1)
par2 = substr(cod,-3,1)
par3 = substr(cod,1,1)
imp1 = substr(cod,-2,1)
imp2 = substr(cod,-4,1)
wpar1 = val(par1)
wpar2 = val(par2)
wpar3 = val(par3)
wimp1 = val(imp1)
wimp2 = val(imp2)
pare = wpar1 + wpar2 + wpar3
impa = wimp1 + wimp2
pares = pare * 3
total = pares + impa 
wnum = substr(str(total),-1)
mnum = val(wnum)
if mnum # 0
   wdig = 10 - mnum
else
   wdig = 0
endif
wcod = str(var) 
wcodigo = stuff(str(wdig),9,1,wcod)
wcodcli = val(wcodigo)
return




