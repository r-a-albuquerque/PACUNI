set color to
set date brit
set scor off
teal()
use upprod01
if reccount() = 0
   aviso("Nao ha dados a serem impressos")
   close all
   return
endif
wlin = 0
wpag = 1
do while .t.
   cabecalho(" Relatorio de Produtos")
   rodape(" ESC - FIM ")
   boxe(10,20,14,60)
   setcolor ("w+/bg,n/w")
   @ 11,22 prompt "Imprimir ordenado por Descricao       "
   @ 12,22 prompt "Imprimir ordenado por Codigo          "
   @ 13,22 prompt "Imprimir ordenado por Fornecedor      "
   menu to oprel
   if oprel = 1
      set index to upprodi2
      wtipo = "Ordenado por Descricao     "
      warq  = "upprodes"
   elseif oprel = 2
      wtipo = "Ordenado por Codigo        "
      warq  = "upprodco"
      set index to upprodi1
   elseif lastkey()==27
      exit
   endif
   do while .t.
      confirma("Confirma Impressao? <S/N>")
      if wconf = "S"
         if ! isprinter()
            set curs off
            rodape("Aguarde, emitindo relatorio...  ESC-Fim")
            set device to print
            chr(15)
            set printer on
            set print to (warq)
            set filter to ! deleted()
            do while ! eof()
               @ 00,00 say "*"+ repl("-",139)+ "*"
               @ 01,00 say "* Programa de Automacao Comercial" + "   -   " + wtipo 
               @ 01,130 say "Pag:      *"
               @ 01,134 say wpag pict "99"
               @ 02,00 say "*"+ repl("-",139)+ "*"                                                                                      
               @ 03,00 say "* Codigo       Descricao                             Endereco                        Municipio             CEP        UF    Telefone       *"
               @ 04,00 say "*"+ repl("-",139)+ "*"
               wlin = 6
               do while wlin < 58 .and. ! eof() .and. inkey() # 27
                  @ wlin,00 say codpro pict "99999-9" 
                  @ wlin,16 say despro pict "@!"
                  wlin = wlin + 1
                  skip
               enddo
               if wlin < 58
                  wlin = 58
               endif
               if lastkey() == 27
                  @ prow()+3,00 say "<< Abortado >>" 
               endif
               wpag = wpag + 1
            enddo
            eject
            set devi to screen
            set printer off
            chr(18)
            set printer to
            exit
         else
            aviso("Impressora nao Disponivel")
         endif
      else
         exit
      endif
   enddo
enddo
close all
cls
return



