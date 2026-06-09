set date brit
set scor off
set talk off
set wrap on
form_tela()
private ha_dad
do while .t.
   rodape(" ESC-Fim ")
   if term="S"
      aviso("Impossivel executar sistema.")
      efeito()
   endif
   if avis_fech=.t.
      aviso("Execute o fechamento mensal")
      avis_fech=.f.
   endif
   boxe(07,00,15,24)
   setcolor(cor)
   @ 08,01 prompt "Cadastros              "
   @ 09,01 prompt "Entradas e Saidas      "
   @ 10,01 prompt "Contas a Receber       "
   @ 11,01 prompt "Contas a Pagar         "
   @ 12,01 prompt "Estoque                "
   @ 13,01 prompt "Relatorios             "
   @ 14,01 prompt "Manutencao do Sistema  "
   menu to op
   menup:=savescreen(01,00,23,79)
   if op = 1
      do while .t.
         setcolor(cor)
         boxe(07,25,11,39)
         @ 08,26 prompt "Clientes     "
         @ 09,26 prompt "Produtos     "
         @ 10,26 prompt "Fornecedores "
         *@ 11,26 prompt "Bancos       "
         menu to opcada
         menucada:=savescreen(02,00,22,79)
         if opcada = 1
            do pccliebr
         elseif opcada = 2
            do pcprodbr
         elseif opcada = 3
            do pcfornbr
         elseif opcada = 4
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,22,79,menucada)
      enddo
   elseif op=2
      do while .t.
         setcolor(cor)
         boxe(08,25,12,50)
         @ 09,26 prompt "Entrada de Mercadorias  "
         @ 10,26 prompt "Devoluáao de Mercadorias"
         @ 11,26 prompt "Saida de Mercadorias    "
         public opensa
         menu to opensa
         menuensa:=savescreen(02,00,24,79)
         if opensa= 1
           do pcentrad
         elseif opensa = 2
           do pcentrad
         elseif opensa = 3
           do pcvendas
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,24,79,menuensa)
      enddo
   elseif op=3
      do while .t.
         setcolor(cor)
         boxe(10,25,13,59)
         @ 11,26 prompt "Cadastro de Titulos a Receber    "
         @ 12,26 prompt "Consulta de Titulos Pagos        "
         menu to oprec 
         menurec:=savescreen(02,00,22,79)
         if oprec= 1
            do pccrecbr
         elseif oprec = 2
            do pctitpag
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,22,79,menurec)
      enddo
   elseif op=4
      do while .t.
         setcolor(cor)
         boxe(10,25,13,59)
         @ 11,26 prompt "Cadastro de Titulos a Pagar      "
         @ 12,26 prompt "Consulta de Pagamentos Efetuados "
         menu to oprec 
         menupag:=savescreen(02,00,22,79)
         if oprec= 1
            do pccpagbr
         elseif oprec = 2
            do pcpgefet
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,22,79,menupag)
      enddo
   elseif op=5
      do while .t.
         setcolor(cor)
         boxe(12,25,17,61)
         @ 13,26 prompt "Atualizaá∆o dos Precos dos Produtos"
         @ 14,26 prompt "Movimentacao do Estoque            "
         @ 15,26 prompt "Resumo do Estoque                  "
         @ 16,26 prompt "Fechamento Mensal                  "
         menu to opcus
         menucus:=savescreen(02,00,24,79)
         if opcus= 1
            do pcatcust
         elseif opcus = 2
            do pcconcus
         elseif opcus = 3
            resumo_est()
         elseif opcus = 4
            do pcfemens
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,24,79,menucus)
      enddo
   elseif op=6
      do while .t.
         setcolor(cor)
         boxe(08,25,14,45)
         @ 09,26 prompt " Cadastros         "
         @ 10,26 prompt " Entradas e Saidas "
         @ 11,26 prompt " Recebimentos      "
         @ 12,26 prompt " Pagamentos        "         
         @ 13,26 prompt " Estoque           "
         menu to oprel
         menurel:=savescreen(02,00,24,79)
         if oprel = 1
            do while .t.
               boxe(08,46,12,61)                   
               @ 09,47 prompt " Clientes     "
               @ 10,47 prompt " Produtos     "
               @ 11,47 prompt " Fornecedores "
               menu to opcada
               menucad:=savescreen(02,00,24,79)
               if opcada=1
                  pcrelats(1)
               elseif opcada=2
                  pcrelats(2)
               elseif opcada=3
                  pcrelats(3)
               elseif lastkey()==27
                  exit
               endif
               restscreen(02,00,24,79,menucad)
            enddo
         elseif oprel=2
            do while .t.
               boxe(09,46,12,72)                   
               @ 10,47 prompt " Vendas Efetuadas        "
               @ 11,47 prompt " Entradas de Mercadorias "
               *@ 12,47 prompt " Mercadorias Devolvidas  "
               menu to opentr
               menuent:=savescreen(02,00,24,79)
               if opentr=1
                  pcrelats(4)
               elseif opentr=2
                  pcrelats(5)
               elseif opentr=3
                  pcrelats(6)
               elseif lastkey()==27
                  exit
               endif
               restscreen(02,00,24,79,menuent)
            enddo
         elseif oprel=3
            do while .t.
               boxe(10,46,14,58)                   
               @ 11,47 prompt " Ö Receber "
               @ 12,47 prompt " Recebidos "
               @ 13,47 prompt " Vencidos  "
               menu to oprece
               menurec:=savescreen(02,00,24,79)
               if oprece=1
                  pcrelats(7)
               elseif oprece=2
                  pcrelats(8)
               elseif oprece=3
                  pcrelats(9)
               elseif lastkey()==27
                  exit
               endif
               restscreen(02,00,24,79,menurec)
            enddo
         elseif oprel=4
            do while .t.
               boxe(11,46,15,58)                   
               @ 12,47 prompt " Ö Pagar   "
               @ 13,47 prompt " Pagos     "
               @ 14,47 prompt " Vencidos  "
               menu to oppaga
               menupag:=savescreen(02,00,24,79)
               if oppaga=1
                  pcrelats(10)
               elseif oppaga=2
                  pcrelats(11)
               elseif oppaga=3
                  pcrelats(12)
               elseif lastkey()==27
                  exit
               endif
               restscreen(02,00,24,79,menupag)
            enddo
         elseif oprel=5
            do while .t.
               boxe(12,46,16,77)                   
               @ 13,47 prompt " Produtos em Excesso          "
               @ 14,47 prompt " Produtos em Falta            "
               @ 15,47 prompt " Fechamento Mensal            "
               menu to opesto
               menuest:=savescreen(02,00,24,79)
               if opesto=1
                  pcrelats(13)
               elseif opesto=2
                  pcrelats(14)
               elseif opesto=3
                  pcrelats(15)
               elseif lastkey()==27
                  exit
               endif
               restscreen(02,00,24,79,menuest)
            enddo
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,24,79,menurel)
      enddo
   elseif op=7
      do while .t.
         setcolor(cor)
         boxe(14,25,17,55)
         @ 15,26 prompt "Indexaáao                    "
         @ 16,26 prompt "Limpeza de Arquivos          "
         *@ 17,26 prompt "Copiar arquivos para disquete"
         menu to opmanu
         menumanu:=savescreen(02,00,24,79)
         if opmanu = 1
            do pcmanute
         elseif opmanu = 2
            do pcmanute
         elseif lastkey()==27
            exit
         endif
         restscreen(02,00,24,79,menumanu)
      enddo
   elseif lastkey()==27
      tone(900)
      opfim={"Sim","Nao"}
      final = alert("Deseja realmente finalizar o sistema?",opfim)
      if final = 1
         exit
      endif
   endif
   restscreen(01,00,23,79,menup)
   selecao= ' '
enddo
efeito()

******************************************************************************************
* Relatorios                                                                             *
******************************************************************************************
function pcrelats(var)
form_tela()
rodape("ESC-Fim")
do while .t.
   if var=1
      ha_dados("pcclie01",1)
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Clientes Cadastrados")
         rodape("Selecione uma opcao ou ESC para terminar")
         boxe(07,29,11,51)
         @ 08,30 prompt "Clientes (por codigo)"
         @ 09,30 prompt "Clientes (por nome)  "
         @ 10,30 prompt "Clientes (por C.G.C.)"
         menu to opt
         if opt=1
            set index to pccliei1      
         elseif opt=2
            set index to pccliei2
         elseif opt=3
            set index to pccliei3
         elseif lastkey()==27
            exit
         endif
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         do while ! eof()
            rel_cabeca("Relatorio de Clientes Cadastrados",wpag)

            @ 03,00 say " Codigo Nome                                 C.G.C.             Inscr.Estadual"
            @ 04,00 say "        Endereco                             Bairro             CEP"
            @ 05,00 say "        Municipio                            UF                 Telefone"   
            @ 06,00 say "        Contato C/"
            wlin=8
            do while wlin < 56 .and. ! eof()
               @ wlin+0,00 say pcclie01->codcli pict "99999-9"
               @ wlin+0,08 say pcclie01->nomcli pict "@!"
               @ wlin+0,45 say pcclie01->cgccli pict "@R 99.999.999/9999-99"
               @ wlin+0,64 say pcclie01->inscli pict "999.999.999.999"
               @ wlin+1,08 say pcclie01->endcli pict "@!"
               @ wlin+1,45 say pcclie01->baicli pict "@!S18"
               @ wlin+1,64 say pcclie01->cepcli pict "99999-999"
               @ wlin+2,08 say pcclie01->muncli pict "@!"
               @ wlin+2,45 say pcclie01->estcli pict "@!"
               @ wlin+2,64 say pcclie01->foncli pict "(9999) 9999-9999"
               @ wlin+3,08 say pcclie01->concli 
               skip
               wlin=wlin+5
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=2
      ha_dados("pcprod01",1)
      cabecalho("Relatorio de Produtos Cadastrados")
      rodape("Selecione uma opcao ou ESC para terminar")
      boxe(07,25,12,55)
      @ 08,26 prompt "Manufaturados (por codigo)  "
      @ 09,26 prompt "Manufaturados (por descricao"
      @ 10,26 prompt "Materia-Prima (por codigo)  "
      @ 11,26 prompt "Materia-Prima (por descricao"
      menu to opt
      titrel="Relatorio de Produtos Cadastrados"
      if opt=1
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi1
         titrel=titrel + " " + "(Manufaturados)"
      elseif opt=2
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi2
         titrel=titrel + " " + "(Manufaturados)"
      elseif opt=3
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi1
         titrel=titrel + " " + "(Materia-Prima)"
      elseif opt=4
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi2
         titrel=titrel + " " + "(Materia-Prima)"
      elseif lastkey()==27
         exit
      endif
      ha_dados("pcprod01",2)
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         do while ! eof()
            rel_cabeca(titrel,wpag)
            @ 03,00 say chr(15)
            @ 03,00 say " Codigo Descricao                        Volume Fechado    Volume Unitario Und.Med.  Custo Unitario  Venda Unitario  Estoque Atual"
            @ 04,00 say chr(18)
            wlin=5
            do while wlin < 56 .and. ! eof()
               @ wlin+0,00 say chr(15)
               @ wlin+0,00 say pcprod01->codpro pict "99999-9"
               @ wlin+0,08 say pcprod01->despro pict "@!"
               @ wlin+0,43 say pcprod01->embfec
               @ wlin+0,49 say pcprod01->quafec
               @ wlin+0,63 say pcprod01->embuni
               @ wlin+0,68 say pcprod01->quauni
               @ wlin+0,79 say pcprod01->undmed
               @ wlin+0,88 say pcprod01->precus pict "@E 99,999.99"
               @ wlin+0,104 say pcprod01->preven pict "@E 99,999.99"
               @ wlin+0,114 say pcprod01->estpro pict "9,999,999.999"
               @ wlin+0,00 say chr(18)
               skip
               wlin=wlin+1
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=3
      ha_dados("pcforn01",1)
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Fornecedores Cadastrados")
         rodape("Selecione uma opcao ou ESC para terminar")
         boxe(07,27,10,53)
         @ 08,28 prompt "Fornecedores (por razao) "
         @ 09,28 prompt "Fornecedores (por C.G.C.)"
         menu to opt
         if opt=1
            set index to pcforni2
         elseif opt=2
            set index to pcforni1
         elseif lastkey()==27
            exit
         endif
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         do while ! eof()
            rel_cabeca("Relatorio de Fornecedores Cadastrados",wpag)
            @ 03,00 say " C.G.C.              Razao Social                            "           
            @ 04,00 say "                     Endereco                        CEP      "
            @ 05,00 say "                     Municipio                       UF        Telefone"
            wlin=7
            do while wlin < 56 .and. ! eof()
               @ wlin+0,01 say pcforn01->cgcfor pict "@R 99.999.999/9999-99"
               @ wlin+0,21 say pcforn01->razfor pict "@!"
               @ wlin+1,21 say pcforn01->endfor pict "@!"
               @ wlin+1,53 say pcforn01->cepfor pict "99999-999"
               @ wlin+2,21 say pcforn01->munfor pict "@!"
               @ wlin+2,53 say pcforn01->estfor pict "@!"
               @ wlin+2,63 say pcforn01->telfor pict "(9999) 9999-9999"
               skip
               wlin=wlin+4
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=4
      ha_dados("pciteven",1)
      select 1
      use pciteven
      index on dta_vend to indtmp
      use pciteven index indtmp
      select 2
      use pcclie01 index pccliei1
      select 3
      use pcprod01 index pcprodi1
      wdata=date()
      do while .t. .and. ha_dad="S"
         cabecalho("Relatorio de Vendas Efetuadas")
         rodape("ESC-Fim")
         boxe(07,26,09,54)
         setcursor(1)
         @ 08,27 say "Data da Venda..:" get wdata valid(! empty(wdata))
         read
         if lastkey()==27
            exit
         endif
         select 1
         seek wdata
         if eof()
            aviso("Nao existem vendas nesta data.")
            loop
         else
            exit
         endif
      enddo
      setcursor(0)
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         notant=0
         wtotger=0
         do while ! eof()
            rel_cabeca("Relatorios das Vendas Efetuadas em " + dtoc(wdata),wpag)
            @ 03,00 say " Cliente                                                 N.Fiscal   Total N.F. "
            wlin=3
            do while wlin < 56 .and. ! eof()
               if dta_vend = wdata
                  wnota=pciteven->num_nfsc
                  wprod=pciteven->cod_prod   
                  wquan=pciteven->qtd_prod
                  if wnota # notant
                     wlin=wlin+2
                     wcodi=pciteven->cod_clie
                     wprod=pciteven->cod_prod   
                     wquan=pciteven->qtd_prod
                     wtotnot=pciteven->val_nfsc
                     select 2
                     seek wcodi
                     @ wlin,01 say pcclie01-> cgccli pict "@R 99.999.999/9999-99"
                     @ wlin,21 say pcclie01-> nomcli pict "@!"
                     @ wlin,58 say wnota pict "9999999"
                     @ wlin,66 say wtotnot pict "@E 9,999,999.99"
                     wtotger=wtotger+wtotnot
                     select 3
                     seek wprod
                     @ wlin+1, 03 say pcprod01->codpro pict "99999-9"
                     @ wlin+1, 11 say pcprod01->despro
                     @ wlin+1, 43 say wquan pict "999,999.999"
                     @ wlin+1, 55 say pcprod01->preven pict "@E 99,999.99"
                     @ wlin+1, 66 say (pcprod01->preven * wquan) pict "@E 9,999,999.99"
                     select 1
                     notant=pciteven->num_nfsc
                     wlin=wlin+1
                  else
                     select 3
                     seek wprod
                     @ wlin+1, 03 say pcprod01->codpro pict "99999-9"
                     @ wlin+1, 11 say pcprod01->despro
                     @ wlin+1, 43 say wquan pict "999,999.999"
                     @ wlin+1, 55 say pcprod01->preven pict "@E 99,999.99"
                     @ wlin+1, 66 say (pcprod01->preven * wquan) pict "@E 9,999,999.99"
                     wlin=wlin+1
                     select 1                     
                  endif
               endif
               skip
             enddo
             if eof()
                @ wlin+2,01 say repl("-",78)
                @ wlin+3,49 say "Total do Dia.:"
                @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
             endif
             rel_rodape()
             wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=5
      ha_dados("pciteent",1)
      select 1
      use pciteent
      index on dta_entr to indtmp
      use pciteent index indtmp
      select 2
      use pcforn01 index pcforni1
      select 3
      use pcprod01 index pcprodi1
      cabecalho("Relatorio das Entradas Efetuadas")
      rodape("ESC-Fim")
      boxe(07,26,09,54)
      wdata=date()
      do while .t.
         setcursor(1)
         @ 08,27 say "Data da Entrada:" get wdata valid(! empty(wdata))
         read
         if lastkey()==27
            exit
         endif
         select 1
         seek wdata
         if eof()
            aviso("Nao existem entradas nesta data.")
            loop
         else
            exit
         endif
      enddo
      setcursor(0)
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0
         do while ! eof()
            rel_cabeca("Relatorios das Entradas Efetuadas em " + dtoc(wdata),wpag)
            @ 03,00 say " Fornecedor                                              N.Fiscal   Total N.F. "
            wlin=3
            do while wlin < 56 .and. ! eof()
               if pciteent->dta_entr = wdata
                  wnota=pciteent->num_nfsc
                  wprod=pciteent->cod_prod   
                  wquan=pciteent->qtd_prod
                  if wnota # notant
                     wlin=wlin+2
                     wcodi=pciteent->cgc_forn
                     wprod=pciteent->cod_prod   
                     wquan=pciteent->qtd_prod
                     wtotnot=pciteent->val_nfsc
                     select 2
                     seek wcodi
                     @ wlin,01 say pcforn01-> cgcfor pict "@R 99.999.999/9999-99"
                     @ wlin,21 say pcforn01-> razfor pict "@!S35"
                     @ wlin,58 say wnota pict "9999999"
                     @ wlin,66 say wtotnot pict "@E 9,999,999.99"
                     wtotger=wtotnot+wtotger
                     select 3
                     seek wprod
                     @ wlin+1, 03 say pcprod01->codpro pict "99999-9"
                     @ wlin+1, 11 say pcprod01->despro
                     @ wlin+1, 43 say wquan pict "999,999.999"
                     @ wlin+1, 55 say pcprod01->preven pict "@E 99,999.99"
                     @ wlin+1, 66 say (pcprod01->precus * wquan) pict "@E 9,999,999.99"
                     select 1
                     notant=pciteent->num_nfsc
                     wlin=wlin+1
                  else
                     select 3
                     seek wprod
                     @ wlin+1, 03 say pcprod01->codpro pict "99999-9"
                     @ wlin+1, 11 say pcprod01->despro
                     @ wlin+1, 43 say wquan pict "999,999.999"
                     @ wlin+1, 55 say pcprod01->preven pict "@E 99,999.99"
                     @ wlin+1, 66 say (pcprod01->precus * wquan) pict "@E 9,999,999.99"
                     wlin=wlin+1
                     select 1                     
                  endif
               endif
               skip
             enddo
             if eof()
                @ wlin+2,01 say repl("-",78)
                @ wlin+3,49 say "Total do Dia.:"
                @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
             endif
             rel_rodape()
             wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=7
      ha_dados("pccrec01",1)
      select 1
      use pccrec01 
      index on str(num_nfsc) + dtos(dta_venc) to indtmp
      use pccrec01 index indtmp  
      select 2
      use pcclie01 index pccliei1
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Receber")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas a Receber",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.        Cliente    "
            @ 04,00 say "                             Parc. Valor Parc.      Emissao     Vencto" 
            wlin=6
            do while wlin < 56 .and. ! eof()
               if pccrec01-> dta_venc >= date()
                  IF PCCREC01->NUM_NFSC # notant
                     wlin=wlin+1
                     @ wlin,01 say pccrec01->num_nfsc pict "9999999"
                     @ wlin,11 say pccrec01->val_nfsc pict "@E 999,999.99"
                     wcod=pccrec01->cod_clie
                     select 2
                     seek wcod
                     @ wlin,25 say pcclie01->codcli pict "99999-9"
                     @ wlin,33 say pcclie01->nomcli pict "@!"
                     select 1
                     wlin=wlin+1
                  endif
                  @ wlin,31 say pccrec01->num_parc pict "99"
                  @ wlin,35 say pccrec01->val_parc pict "@E 999,999.99"
                  @ wlin,51 say pccrec01->dta_emis
                  @ wlin,63 say pccrec01->dta_venc
                  wtotger=(pccrec01->val_parc)+wtotger
                  notant=pccrec01->num_nfsc
                  wlin=wlin+1
               endif
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=8
      ha_dados("pccaixa1",1)
      select 1
      use pccaixa1 
      index on str(num_nfsc) + dtos(dta_pagt) to indtmp
      use pccaixa1 index indtmp  
      select 2
      use pcclie01 index pccliei1
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Recebidas")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas Recebidas",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.        Cliente    "
            @ 04,00 say "               Parc. Valor Parc.   Valor Pago  Emissao      Vencto      Pagto"
            wlin=6
            do while wlin < 56 .and. ! eof()
               IF pccaixa1->NUM_NFSC # notant
                  wlin=wlin+1
                  @ wlin,01 say pccaixa1->num_nfsc pict "9999999"
                  @ wlin,11 say pccaixa1->val_nfsc pict "@E 999,999.99"
                  wcod=pccaixa1->cod_clie
                  select 2
                  seek wcod
                  @ wlin,25 say pcclie01->codcli pict "99999-9"
                  @ wlin,33 say pcclie01->nomcli pict "@!"
                  select 1
                  wlin=wlin+1
               endif
               @ wlin,17 say pccaixa1->num_parc pict "99"
               @ wlin,21 say pccaixa1->val_parc pict "@E 999,999.99"
               @ wlin,35 say pccaixa1->val_pago pict "@E 999,999.99"
               @ wlin,47 say pccaixa1->dta_emis
               @ wlin,59 say pccaixa1->dta_venc
               @ wlin,70 say pccaixa1->dta_pagt
               wtotger=(pccaixa1->val_pago)+wtotger
               notant=pccaixa1->num_nfsc
               wlin=wlin+1
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=9
      ha_dados("pccrec01",1)
      select 1
      use pccrec01 
      index on str(num_nfsc) + dtos(dta_venc) to indtmp
      use pccrec01 index indtmp  
      select 2
      use pcclie01 index pccliei1
      select 1
      ha_dad="N"
      do while ! eof()
         if dta_venc < date()
            ha_dad="S"
            exit
         endif
         skip
      enddo
      go bottom
      if ha_dad="N"
         close all
         aviso("Nao ha dados a serem impressos.")
      endif
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Receber Vencidas")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas a Receber Vencidas",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.        Cliente    "
            @ 04,00 say "               Parc. Valor Parc.      Emissao     Vencto        Atraso" 
            wlin=6
            do while wlin < 56 .and. ! eof()
               if pccrec01-> dta_venc < date()
                  IF PCCREC01->NUM_NFSC # notant
                     wlin=wlin+1
                     @ wlin,01 say pccrec01->num_nfsc pict "9999999"
                     @ wlin,11 say pccrec01->val_nfsc pict "@E 999,999.99"
                     wcod=pccrec01->cod_clie
                     select 2
                     seek wcod
                     @ wlin,25 say pcclie01->codcli pict "99999-9"
                     @ wlin,33 say pcclie01->nomcli pict "@!"
                     select 1
                     wlin=wlin+1
                  endif
                  @ wlin,17 say pccrec01->num_parc pict "99"
                  @ wlin,21 say pccrec01->val_parc pict "@E 999,999.99"
                  @ wlin,37 say pccrec01->dta_emis
                  @ wlin,49 say pccrec01->dta_venc
                  @ wlin,60 say date()-(pccrec01->dta_venc) pict "99,999"
                  @ wlin,67 say "dia(s)"
                  wtotger=(pccrec01->val_parc)+wtotger
                  notant=pccrec01->num_nfsc
                  wlin=wlin+1
               endif
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=10
      ha_dados("pccpag01",1)
      select 1
      use pccpag01 
      index on str(num_nfsc) + dtos(dta_venc) to indtmp
      use pccpag01 index indtmp  
      select 2
      use pcforn01 index pcforni1
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Pagar")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas a Pagar",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.   Fornecedor "
            @ 04,00 say "                             Parc. Valor Parc.      Emissao     Vencto" 
            wlin=6
            do while wlin < 56 .and. ! eof()
               if pccpag01-> dta_venc >= date()
                  IF pccpag01->NUM_NFSC # notant
                     wlin=wlin+1
                     @ wlin,01 say pccpag01->num_nfsc pict "9999999"
                     @ wlin,11 say pccpag01->val_nfsc pict "@E 999,999.99"
                     wcod=pccpag01->cgc_forn
                     select 2
                     seek wcod
                     @ wlin,24 say pcforn01->cgcfor pict "@R 99.999.999/9999-99"
                     @ wlin,44 say pcforn01->razfor pict "@!S35"
                     select 1
                     wlin=wlin+1
                  endif
                  @ wlin,31 say pccpag01->num_parc pict "99"
                  @ wlin,35 say pccpag01->val_parc pict "@E 999,999.99"
                  @ wlin,51 say pccpag01->dta_entr
                  @ wlin,63 say pccpag01->dta_venc
                  wtotger=(pccpag01->val_parc)+wtotger
                  notant=pccpag01->num_nfsc
                  wlin=wlin+1
               endif
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=11
      ha_dados("pcpgefe1",1)
      select 1
      use pcpgefe1 
      index on str(num_nfsc) + dtos(dta_pagt) to indtmp
      use pcpgefe1 index indtmp  
      select 2
      use pcforn01 index pcforni1
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Pagas")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas Pagas",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.   Fornecedor "
            @ 04,00 say "               Parc. Valor Parc.   Valor Pago  Emissao      Vencto      Pagto"
            wlin=6
            do while wlin < 56 .and. ! eof()
               IF pcpgefe1->NUM_NFSC # notant
                  wlin=wlin+1
                  @ wlin,01 say pcpgefe1->num_nfsc pict "9999999"
                  @ wlin,11 say pcpgefe1->val_nfsc pict "@E 999,999.99"
                  wcod=pcpgefe1->cgc_forn
                  select 2
                  seek wcod
                  @ wlin,24 say pcforn01->cgcfor pict "@R 99.999.999/9999-99"
                  @ wlin,44 say pcforn01->razfor pict "@!S35"
                  select 1
                  wlin=wlin+1
               endif
               @ wlin,17 say pcpgefe1->num_parc pict "99"
               @ wlin,21 say pcpgefe1->val_parc pict "@E 999,999.99"
               @ wlin,35 say pcpgefe1->val_pago pict "@E 999,999.99"
               @ wlin,47 say pcpgefe1->dta_entr
               @ wlin,59 say pcpgefe1->dta_venc
               @ wlin,70 say pcpgefe1->dta_pagt
               wtotger=(pcpgefe1->val_pago)+wtotger
               notant=pcpgefe1->num_nfsc
               wlin=wlin+1
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=12
      ha_dados("pccpag01",1)
      select 1
      use pccpag01 
      index on str(num_nfsc) + dtos(dta_venc) to indtmp
      use pccpag01 index indtmp  
      select 2
      use pcforn01 index pcforni1
      select 1
      ha_dad="N"
      do while ! eof()
         if dta_venc < date()
            ha_dad="S"
            exit
         endif
         skip
      enddo
      go bottom
      if ha_dad="N"
         close all
         aviso("Nao ha dados a serem impressos.")
      endif
      do while lastkey() # 27 .and. ha_dad = "S"
         cabecalho("Relatorio de Contas a Pagar Vencidas")
         rodape("ESC-Fim")
         confirma("Confirma impress∆o do relatorio? <S/N>")
         if wconf = "N"       
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         wtotger=0
         notant=0 
         do while ! eof()
            rel_cabeca("Relatorios de Contas a Pagar Vencidas",wpag)
            @ 03,00 say " N.Fiscal  Valor N.F.   Fornecedor "
            @ 04,00 say "               Parc. Valor Parc.      Emissao     Vencto          Atraso" 
            wlin=6
            do while wlin < 56 .and. ! eof()
               if pccpag01-> dta_venc < date()
                  IF PCCpag01->NUM_NFSC # notant
                     wlin=wlin+1
                     @ wlin,01 say pccpag01->num_nfsc pict "9999999"
                     @ wlin,11 say pccpag01->val_nfsc pict "@E 999,999.99"
                     wcod=pccpag01->cgc_forn
                     select 2
                     seek wcod
                     @ wlin,24 say pcforn01->cgcfor pict "@R 99.999.999/9999-99"
                     @ wlin,44 say pcforn01->razfor pict "@!S35"
                     select 1
                     wlin=wlin+1
                  endif
                  @ wlin,17 say pccpag01->num_parc pict "99"
                  @ wlin,21 say pccpag01->val_parc pict "@E 999,999.99"
                  @ wlin,37 say pccpag01->dta_entr
                  @ wlin,49 say pccpag01->dta_venc
                  @ wlin,60 say date()-(pccpag01->dta_venc) pict "99,999"
                  @ wlin,67 say "dia(s)"
                  wtotger=(pccpag01->val_parc)+wtotger
                  notant=pccpag01->num_nfsc
                  wlin=wlin+1
               endif
               skip
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=13
      ha_dados("pcprod01",1)
      cabecalho("Produtos em Excesso no Estoque")
      rodape("Selecione uma opcao ou ESC para terminar")
      boxe(07,25,12,55)
      @ 08,26 prompt "Manufaturados (por codigo)  "
      @ 09,26 prompt "Manufaturados (por descricao"
      @ 10,26 prompt "Materia-Prima (por codigo)  "
      @ 11,26 prompt "Materia-Prima (por descricao"
      menu to opt
      titrel="Produtos em Excesso no Estoque"
      if opt=1
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi1
         titrel=titrel + " " + "(Manufaturados)"
         convar=pcprod01->estmax
      elseif opt=2
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi2
         titrel=titrel + " " + "(Manufaturados)"
      elseif opt=3
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi1
         titrel=titrel + " " + "(Materia-Prima)"
      elseif opt=4
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi2
         titrel=titrel + " " + "(Materia-Prima)"
      elseif lastkey()==27
         exit
      endif
      ha_dados("pcprod01",2)
      if ha_dad="S"
         rodape("Aguarde, organizando arquivos...")
         cont=0
         do while ! eof()
            if estpro > estmax .and. estmax > 0
               cont=1
               exit
            endif
            skip
         enddo
         if cont=0
            aviso("Nao ha dados a serem impressos.")
            ha_dad="N"
         endif
      endif
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         do while ! eof()
            rel_cabeca(titrel,wpag)
            @ 03,00 say " Codigo Descricao                       Volume Unit   Estoque   Em Excesso"
            wlin=5                                                                                                                               
            do while wlin < 56 .and. ! eof()
               if estpro > estmax .and. estmax > 0
                  @ wlin+0,00 say pcprod01->codpro pict "99999-9"
                  @ wlin+0,08 say pcprod01->despro pict "@!"
                  @ wlin+0,40 say pcprod01->embuni
                  @ wlin+0,44 say pcprod01->quauni
                  @ wlin+0,49 say pcprod01->undmed
                  @ wlin+0,52 say pcprod01->estpro pict "99,999.99"               
                  @ wlin+0,64 say (pcprod01->estpro - pcprod01->estmax) pict "99,999.99"
                  wlin=wlin+1
               endif
               skip
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=14
      ha_dados("pcprod01",1)
      cabecalho("Produtos com Estoque Minimo")
      rodape("Selecione uma opcao ou ESC para terminar")
      boxe(07,25,12,55)
      @ 08,26 prompt "Manufaturados (por codigo)  "
      @ 09,26 prompt "Manufaturados (por descricao"
      @ 10,26 prompt "Materia-Prima (por codigo)  "
      @ 11,26 prompt "Materia-Prima (por descricao"
      menu to opt
      titrel="Produtos com Estoque Minimo"
      if opt=1
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi1
         titrel=titrel + " " + "(Manufaturados)"
         convar=pcprod01->estmax
      elseif opt=2
         set filter to tipest = "MANUFATURADO"      
         set index to pcprodi2
         titrel=titrel + " " + "(Manufaturados)"
      elseif opt=3
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi1
         titrel=titrel + " " + "(Materia-Prima)"
      elseif opt=4
         set filter to tipest = "MATERIA-PRIMA"     
         set index to pcprodi2
         titrel=titrel + " " + "(Materia-Prima)"
      elseif lastkey()==27
         exit
      endif
      ha_dados("pcprod01",2)
      if ha_dad="S"
         rodape("Aguarde, organizando arquivos...")
         cont=0
         do while ! eof()
            if estmin > estpro .and. estmin > 0
               cont=1
               exit
            endif
            skip
         enddo
         if cont=0
            aviso("Nao ha dados a serem impressos.")
            ha_dad="N"
         endif
      endif
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         do while ! eof()
            rel_cabeca(titrel,wpag)
            @ 03,00 say " Codigo Descricao                       Volume Unit   Estoque   Diferenca"
            wlin=5                                                                                                                               
            do while wlin < 56 .and. ! eof()
               if estmin > estpro .and. estmin > 0
                  @ wlin+0,00 say pcprod01->codpro pict "99999-9"
                  @ wlin+0,08 say pcprod01->despro pict "@!"
                  @ wlin+0,40 say pcprod01->embuni
                  @ wlin+0,44 say pcprod01->quauni
                  @ wlin+0,49 say pcprod01->undmed
                  @ wlin+0,52 say pcprod01->estpro pict "99,999.99"               
                  @ wlin+0,64 say (pcprod01->estmin - pcprod01->estpro) pict "99,999.99"
                  wlin=wlin+1
               endif
               skip
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit
   elseif var=15
      ha_dados("pcfemens",1)
      if ha_dad="S"
         select 1
         use pcfemens
         index on mesfec + str(codpro) to indtmp
         use pcfemens index indtmp
         select 2
         use pcprod01 index pcprodi1
         select 1
         cabecalho("Fechamento Mensal")
         rodape("Aguarde, organizando arquivos...")
         set cent off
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
         locate for mesfec = totfech
         cont=0
         if ! eof()
            cont=1
            go top
            wtotger=0
            do while ! eof()
              if mesfec=totfech
                 wcod=codpro
                 select 2
                 seek wcod
                 wpreco=pcprod01->preven
                 select 1
                 wtotger=wtotger+(pcfemens->qtvend*wpreco)
              endif 
              skip 
           enddo 
         endif
         if cont=0
            aviso("Nao ha dados a serem impressos.")
            ha_dad="N"
         endif
      endif
      do while lastkey() # 27 .and. ha_dad = "S"
         confirma("Confirma impressao do relatorio? <S/N>")
         if wconf="N"
            exit
         endif
         to_print()
         if volta="S"
            loop
         endif
         wpag=1
         select 1
         go top
         do while ! eof()
            mes_ext(mesfech)
            rel_cabeca("Fechamento Mensal de " + wmes ,wpag)
            @ 03,00 say " Codigo Descricao                       Qtd.Vendida   Vlr da Venda Perc.Total(%)"
            wlin=5                                                             
            do while wlin < 56 .and. ! eof()
               if mesfec = totfech
                  wcod=pcfemens->codpro
                  select 2
                  seek wcod
                  @ wlin+0,00 say pcprod01->codpro pict "99999-9"
                  @ wlin+0,08 say pcprod01->despro pict "@!"
                  wpreco=pcprod01->preven
                  select 1
                  @ wlin+0,40 say pcfemens->qtvend pict "999,999.999"
                  @ wlin+0,54 say (pcfemens->qtvend*wpreco) pict "@E 9,999,999.99"
                  @ wlin+0,73 say ((pcfemens->qtvend*wpreco) / wtotger)*100 pict "999.99%"
                  wlin=wlin+1
               endif
               skip
               if inkey()==27
                  canc_print(wlin)
               endif
            enddo
            if eof()
               @ wlin+2,01 say repl("-",78)
               @ wlin+3,49 say "Total Geral..:"
               @ wlin+3,64 say wtotger pict "@E 999,999,999.99"
            endif
            rel_rodape()
            wpag=wpag+1
         enddo
         to_tela()
         exit
      enddo
      exit

   else
      exit
   endif
enddo
close all
erase indtmp.ntx
return

********************************************************************************
function ha_dados(var,tip)
if tip=1
   ha_dad="S"
   use (var)
endif
if eof()
   aviso("Nao ha dados a serem impressos.")
   keyboard chr(27)
   ha_dad="N"
   close all
endif
return 

************************************************************************************************
proc to_print
if isprinter()
   rodape("Aguarde, emitindo relatorio...  ESC-Fim")
   setcursor(0)
   set device to print
   set printer on
   *set print to teste
   volta="N"
else
   aviso("Impressora nao disponivel")
   volta="S"
endif
return

************************************************************************************************
proc to_tela
eject
set devi to screen
set printer off
set printer to
setcursor(1)
keyboard chr(27)
return

************************************************************************************************
proc rel_rodape
@ 60,00 say "+" + repl("-",78) + "+"
@ 61,00 say "|"
@ 61,01 say "PAC - Programa de Automacao Comercial"
@ 61,79 say "|"
@ 62,00 say "+" + repl("-",78) + "+"
@ 63,00 say " "

************************************************************************************************
func rel_cabeca(var,pag)
@ 00,00 say "+" + repl("-",78) + "+"
@ 01,00 say "|"
@ 01,01 say var
@ 01,58 say date()
@ 01,70 say "Pag:"
@ 01,74 say pag pict "9999"
@ 01,79 say "|"
@ 02,00 say "+" + repl("-",78) + "+"
************************************************************************************************
func canc_print(lin)
go bottom         
skip
@ lin+2,00 say "<< Abortado >>"
return
****************************************************************************************************


























*proc ver_rel
*telrel()
*public fim
*fim = " "
*do while fim # "S"
*   cabecalho(" Visuazizacao de Relatorios ")
*   rodape("ESC-Fim  ENTER-Seleciona",2)
*   vetores = 0
*   public opver,num_arq
*   opver:={}
*   ult_lin = 7
*   if file("pcclicgc.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Clientes Cadastrados (Ordenado por CGC)"
*      ult_lin = ult_lin + 1
*      num_arq = 1
*   endif
*   if file("pccliraz.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Clientes Cadastrados (Ordenado por Nome)"
*      ult_lin = ult_lin + 1
*      num_arq = 2
*   endif
*   if file("pcforraz.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Fornecedores Cadastrados (Ordenado por Razao)"
*      ult_lin = ult_lin + 1
*      num_arq = 3
*   endif
*   if file("pcforcgc.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Fornecedores Cadastrados (Ordenado por CGC)"
*      ult_lin = ult_lin + 1
*      num_arq = 4
*   endif
*   if file("pcprodco.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Produtos Cadastrados (Ordenado por Codigo)"
*      ult_lin = ult_lin + 1
*      num_arq = 5
*   endif
*   if file("pcprodes.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Produtos Cadastrados (Ordenado por Descricao)"
*      ult_lin = ult_lin + 1
*      num_arq = 6
*   endif
*   if file("pcrelent.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio das Entradas Efetuadas"
*      ult_lin = ult_lin + 1
*      num_arq = 7
*   endif
*   if file("pcrelsai.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio das Saidas Efetuadas"
*      ult_lin = ult_lin + 1
*      num_arq = 8
*   endif
*   if file("pccrerec.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Receber Pendentes"
*      ult_lin = ult_lin + 1
*      num_arq = 9
*   endif
*   if file("pccparec.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Receber Pagos"
*      ult_lin = ult_lin + 1
*      num_arq = 11
*   endif
*   if file("pccverec.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Receber Vencidos"
*      ult_lin = ult_lin + 1
*      num_arq = 10
*   endif
*   if file("pccpapag.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Pagar Pendentes"
*      ult_lin = ult_lin + 1
*      num_arq = 12
*   endif
*   if file("pccbapag.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Pagar Pagos"
*      ult_lin = ult_lin + 1
*      num_arq = 13
*   endif
*   if file("pccvepag.prn")
*      vetores = vetores + 1
*      aadd(opver,vetores)
*      opver[vetores]="Relatorio de Titulos a Pagar Vencidos"
*      ult_lin = ult_lin + 1
*      num_arq = 14
*   endif
*   if ! file("*.prn")
*      aviso("Nao ha relatorios a serem vistos")
*      exit
*   endif
*   setcolor(cor)
*   @ 07,09 to ult_lin+1,71
*   public arq
*   menu_ver=achoice(08,10,ult_lin,70,opver,.t.)
*   if menu_ver = 1
*      cabec=opver[1]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=2
*      cabec=opver[2]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=3
*      cabec=opver[3]
*      reconhece(cabec)
*     visual(arq,cabec)
*  elseif menu_ver=4
*     cabec=opver[4]
*     reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=5
*      cabec=opver[5]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=6
*      cabec=opver[6]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=7
*      cabec=opver[7]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=8
*      cabec=opver[8]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=9
*      cabec=opver[9]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=10
*      cabec=opver[10]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=11
*      cabec=opver[11]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=12
*      cabec=opver[12]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=13
*      cabec=opver[13]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif menu_ver=14
*      cabec=opver[14]
*      reconhece(cabec)
*      visual(arq,cabec)
*   elseif lastkey()==27
*      fim = "S"
*   endif
*   if fim = "S"
*      return(0)
*   endif
*enddo
*return


*func visual(arq,cabec)
*op=menu_ver
*cursor=setcursor()
*setcursor(0)
*save screen to tela_verre
*velha=setcolor()
*setcolor("w+/r")
*@ 24,08 SAY "ALT+I-Imprime  ESC-Fim  Use "+chr(24)+" "+chr(25)+"  End  Home  Page Down  Page Up"
*setcolor(velha)
*cabecalho(cabec)
*file=memoread(arq)
*maxcol(140)
*@ 07,00 to 22,79
*mostra=memoedit(file,08,01,21,78,.f.,"imprime", 144)
*fim = " "
*rodape("ESC-Fim  ENTER-Seleciona")
*setcursor(cursor)
*menu_ver=op
*restore screen from tela_verre
*return

*func imprime
*if lastkey()==279
*   ant_rod=savescreen(24,00,24,79)
*   confirma("Deseja imprimir relatorio? <S/N>")
*   if wconf="S"
*      if isprinter()
*         rodape("Aguarde, emitindo relatorio...   ESC-Aborta")
*          chr(15)
*         set device to print
*         set printer on
*         @ prow(),10 say "**** ***** ***** ***** Teste"
*         @ prow()+1,10 say " "
*     *    eject
*         set printer off
*         set devi to screen
*          chr(18)
*      else
*         aviso("Impressora nao disponivel!")
*      endif
*   endif
*   restscreen(24,00,24,79,ant_rod)
*endif
*

*func reconhece(cabec)
*public arq
*if cabec = "Relatorio de Clientes Cadastrados (Ordenado por CGC)"
*   arq=("pcclicgc.prn")
*elseif cabec = "Relatorio de Clientes Cadastrados (Ordenado por Nome)"
*   arq=("pccliraz.prn")
*elseif cabec = "Relatorio de Fornecedores Cadastrados (Ordenado por Razao)"
*   arq=("pcforraz.prn")
*elseif cabec = "Relatorio de Fornecedores Cadastrados (Ordenado por CGC)"
*   arq=("pcforcgc.prn")
*elseif cabec = "Relatorio de Produtos Cadastrados (Ordenado por Codigo)"
*   arq=("pcprodco.prn")
*elseif cabec = "Relatorio de Produtos Cadastrados (Ordenado por Descricao)"
*   arq=("pcprodes.prn")
*elseif cabec = "Relatorio das Entradas Efetuadas"
*   arq=("pcrelent.prn")
*elseif cabec = "Relatorio das Saidas Efetuadas"
*   arq=("pcrelsai.prn")
*elseif cabec = "Relatorio de Titulos a Receber Pendentes"
*   arq=("pccrerec.prn")
*elseif cabec = "Relatorio de Titulos a Receber Pagos"
*   arq=("pccparec.prn")
*elseif cabec = "Relatorio de Titulos a Receber Vencidos"
*   arq=("pccverec.prn")
*elseif cabec = "Relatorio de Titulos a Pagar Pendentes"
*   arq=("pccpapag.prn")
*elseif cabec = "Relatorio de Titulos a Pagar Pagos"
*   arq=("pccbapag.prn")
*elseif cabec = "Relatorio de Titulos a Pagar Vencidos"
*   arq=("pccvepag.prn")
*endif
*return

