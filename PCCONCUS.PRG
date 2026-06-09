form_tela()
cabecalho(" Movimenta‡ao do Estoque ")
boxe(07,04,20,75)
rodape("F2-Codigo F3-Descri‡ao "+chr(24)+" "+chr(25)+" ESC-Fim")
Use pcprod01 index pcprodi1,pcprodi2
set filter to tipest="MANUFATURADO"
set dele on
set softseek on
setcursor(0)
@ 08,05 say "Codigo..:"
@ 08,27 say "Descricao..:"
@ 09,05 say "Estoque.:"
@ 09,27 say "Preco de Venda:"
@ 10,04 say "ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´"
@ 11,04 say "³                      Saidas Mensais dos Produtos                     ³"
@ 12,04 say "ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´"
@ 13,04 say "³    JAN    ³    FEV    ³    MAR    ³    ABR    ³    MAI    ³    JUN   ³"
@ 14,04 say "ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´"
@ 15,04 say "³           ³           ³           ³           ³           ³          ³"
@ 16,04 say "ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´"
@ 17,04 say "³    JUL    ³    AGO    ³    SET    ³    OUT    ³    NOV    ³    DEZ   ³"
@ 18,04 say "ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´"
@ 19,04 say "³           ³           ³           ³           ³           ³          ³"
@ 20,04 say "ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ"
do while .t.
   save screen to tela01
   setcolor("gr+/b")
   @ 08,14 say pcprod01-> codpro pict "99999-9"
   @ 08,39 say pcprod01-> despro
   @ 09,14 say pcprod01-> estpro pict "9999.999"
   @ 09,42 say pcprod01-> preven pict "@E 999.99"
   @ 15,06 say pcprod01-> said01 pict "99999.999"
   @ 15,18 say pcprod01-> said02 pict "99999.999"
   @ 15,30 say pcprod01-> said03 pict "99999.999"
   @ 15,42 say pcprod01-> said04 pict "99999.999"
   @ 15,54 say pcprod01-> said05 pict "99999.999"
   @ 15,66 say pcprod01-> said06 pict "9999.999"
   @ 19,06 say pcprod01-> said07 pict "99999.999"
   @ 19,18 say pcprod01-> said08 pict "99999.999"
   @ 19,30 say pcprod01-> said09 pict "99999.999"
   @ 19,42 say pcprod01-> said10 pict "99999.999"
   @ 19,54 say pcprod01-> said11 pict "99999.999"
   @ 19,66 say pcprod01-> said12 pict "9999.999"
   setcolor(cor)
   inkey(0)
   if lastkey()==5
      if ! bof()
         skip-1
      endif
   elseif lastkey()==24
      skip
      if eof()
         skip-1
      endif
   elseif lastkey()==27
      exit
   elseif lastkey()==-1
      buscprocod()
   elseif lastkey()==-2
      buscprodes()
   endif
   rest screen from tela01
enddo
setcursor(1)


proc resumo_est
form_tela()
cabecalho(" Resumo do Estoque ")
rodape("Aguarde, organizando arquivos...")
Use pcprod01 index pcprodi1,pcprodi2
set filter to tipest="MANUFATURADO"
set dele on
setcursor(0)
witens = reccount()
sum estpro to westoque
sum preven to wpreven
sum precus to wprecus
wpremedv= (wpreven / witens) 
wpremedc= (wprecus / witens) 
wvalcus = (westoque * wpremedc)
wvalven = (westoque * wpremedv)
wlucro  = (wvalven - wvalcus)
boxe(07,05,21,75)
@ 08,06 say " Quantidade de Itens no estoque...................:"
@ 10,06 say " Valor do Estoque pelo preco de Medio de Custo....: R$"
@ 12,06 say " Valor do Estoque pelo preco de Medio de Venda....: R$"
@ 14,06 say " Preco Medio de Venda dos produtos em estoque.....: R$"
@ 16,06 say " Preco Medio de Custo dos produtos em estoque.....: R$"
@ 18,06 say " Lucro Estimado ( Preco de Venda - Preco de Custo): R$"
@ 20,06 say " Margem Media de Lucro sobre o Pre‡o de Venda.....:(%)"
setcolor("gr+/b")
@ 08,58 say westoque pict "@E9,999,999.999"
@ 10,60 say wvalcus  pict "@E 9,999,999.99"
@ 12,60 say wvalven  pict "@E 9,999,999.99"
@ 14,60 say wpremedv pict "@E 9,999,999.99"
@ 16,60 say wpremedc pict "@E 9,999,999.99"
@ 18,60 say wlucro   pict "@E 9,999,999.99"
@ 20,66 say wpremedv / wpremedc * 100 - 100 pict "999.99"
tone(900,1)
rodape("Tecle ENTER para finalizar.")
inkey(0)
setcolor(cor)
return 1
