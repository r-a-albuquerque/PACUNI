boxe(07,00,21,79)
old_cor:=setcolor()
cabecalho(" Cadastro de Clientes - Exclusao ")
@ 09,08 say "Codigo do Cliente...:" 
@ 10,08 say "Nome/Razao Social...:" 
@ 11,08 say "C.G.C. .............:" 
@ 12,08 say "Inscri‡ao Estadual..:" 
@ 13,08 say "Endereco ...........:" 
@ 14,08 say "Bairro..............:" 
@ 15,08 say "Municipio...........:" 
@ 16,08 say "Estado .............:" 
@ 17,08 say "Fone ...............:" 
@ 18,08 say "CEP ................:" 
@ 19,08 say "Nome do Contato.....:"
corvelha = setcolor()
setcolor("gr+/b")
@ 09,30 say pcclie01 -> codcli pict "99999-9"
@ 10,30 say pcclie01 -> nomcli pict "@!"
@ 11,30 say pcclie01 -> cgccli pict "@R 99.999.999/9999-99" 
@ 12,30 say pcclie01 -> inscli pict "999.999.999.999" 
@ 13,30 say pcclie01 -> endcli pict "@!"
@ 14,30 say pcclie01 -> BAIcli pict "@!"
@ 15,30 say pcclie01 -> muncli pict "@!"
@ 16,30 say pcclie01 -> estcli pict "@!"
@ 17,30 say pcclie01 -> foncli pict "(##99) 9999-9999"
@ 18,30 say pcclie01 -> cepcli pict "99999-999"
@ 19,30 say pcclie01 -> concli pict "@!"
setcolor(corvelha)
confirma(" Confirma Exclusao? <S/N> ")
if wconf = "S"
   delete
endif
aguarde(" Aguarde, organizando arquivos... ")
cls
setcolor(old_cor)
return

