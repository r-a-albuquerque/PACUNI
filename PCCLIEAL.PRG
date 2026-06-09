boxe(07,00,21,79)
cabecalho(" Cadastro de Clientes - Altera‡ao ")
rodape("ESC-Fim")
setcursor(2)
@ 09,08 say "Codigo do Cliente...:"
setcolor("gr+/b")
@ 09,30 say pcclie01 -> codcli pict "99999-9" 
setcolor(cor)
@ 10,08 say "Nome/Razao Social...:" get pcclie01 -> nomcli pict "@!"
@ 11,08 say "C.G.C. .............:" get pcclie01 -> cgccli pict "@R 99.999.999/9999-99" valid(dig_cgc(cgccli,.t.))
@ 12,08 say "Inscri‡ao Estadual..:" get pcclie01 -> inscli pict "999.999.999.999"
@ 13,08 say "Endereco ...........:" get pcclie01 -> endcli pict "@!"
@ 14,08 say "Bairro..............:" get pcclie01 -> BAIcli pict "@!"
@ 15,08 say "Municipio...........:" get pcclie01 -> muncli pict "@!"
@ 16,08 say "Estado .............:" get pcclie01 -> estcli pict "@!"
@ 17,08 say "Fone ...............:" get pcclie01 -> foncli pict "(##99) 9999-9999"
@ 18,08 say "CEP ................:" get pcclie01 -> cepcli pict "99999-999"
@ 19,08 say "Nome do Contato.....:" get pcclie01 -> concli pict "@!"
read
if lastkey() ==27
   setcursor(0)
   clear
   return
endif
if updated()
   confirma("Confirma Altera‡äes? <S/N>")
   if wconf = "S"
      commit
   endif
   aguarde(" Aguarde, organizando arquivos... ")
endif
setcursor(0)
clear
return


