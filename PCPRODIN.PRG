boxe(07,00,21,79)
cabecalho(" Cadastro de Produtos - Inclusao ")
set softseek off
ordemind=dbsetorder()
dbsetorder(1)
Do while lastkey() # 27
   setcursor(1)
   store 0 to wcodpro,wquafec,wquauni,wprecus,wpreven,westpro,westmax,westmin
   wdespro = space(30)
   wembfec = space(3)
   wembuni = space(3)
   wundmed = space(2)
   wtipo = "1"
   wicm=0
   wipi=0
   if selecao="S"
      wcgcfor = cgc
   else
      wcgcfor = space(14)
   endif
   rodape("ESC-Fim")
   @ 09,01 say "Codigo do Produto...:" get wcodpro pict "99999" valid (! empty(wcodpro))
   read
   var = wcodpro
   digito(var)
   seek wcodpro
   if lastkey()==27
      set curs off
      clear
      exit
   endif
   if eof()
      @ 10,01 say "Descri‡ao...........:" get wdespro pict "@!"   valid(! empty(wdespro))
      @ 11,01 say "Emb.Fechada.........:" get wembfec pict "@!"   valid(validacao(wembfec,.t.))
      @ 12,01 say "Quant.Emb.Fechada...:" get wquafec pict "9999" valid(! empty(wquafec))
      @ 13,01 say "Emb.Unit ria........:" get wembuni pict "@!"   valid(validacao(wembuni,.t.))
      @ 14,01 say "Quant.Emb.Unit ria..:" get wquauni pict "9999" valid(! empty(wquauni))
      @ 15,01 say "Unidade de Medida...:" get wundmed pict "@!"   valid(validacao(wundmed,.t.))
      @ 16,01 say "Fornecedor..........:" get wcgcfor pict "@R 99.999.999/9999-99" valid(procura(.t.) .or. empty(wcgcfor))
      @ 17,01 say "Pre‡o de Custo......:" get wprecus pict "@E 9,999.99"
      @ 18,01 say "Pre‡o de Venda......:" get wpreven pict "@E 9,999.99" 
      @ 19,01 say "Tipo.(1/2)..........:" get wtipo   pict "9" valid(wtipo$ "12")
      @ 20,01 say "(1-Manufaturado / 2-Materia-Prima)"
      @ 15,45 say "ICMS................:" get wicm    pict "99.99"
      @ 16,45 say "IPI.................:" get wipi    pict "99.99"
      @ 17,45 say "Estoque Atual.......:" get westpro pict "9999.999"
      @ 18,45 say "Estoque M ximo......:" get westmax pict "9999.999" valid(! empty(westmax))
      @ 19,45 say "Estoque M¡nimo......:" get westmin pict "9999.999" valid(! empty(westmin))
      read
      if lastkey() ==27
         set curs off
         clear
         exit
      endif
      confirma("Confirma Inclusao? <S/N>")
      @ 09,01 clear to 20,78
      if wconf = "S"
         select 1
         append blank
         pcprod01 -> codpro  = wcodpro
         pcprod01 -> despro  = wdespro
         pcprod01 -> embfec  = wembfec
         pcprod01 -> quafec  = wquafec
         pcprod01 -> embuni  = wembuni
         pcprod01 -> quauni  = wquauni
         pcprod01 -> undmed  = wundmed
         pcprod01 -> cgcfor  = wcgcfor
         pcprod01 -> precus  = wprecus
         pcprod01 -> preven  = wpreven
         pcprod01 -> estpro  = westpro
         pcprod01 -> estmax  = westmax
         pcprod01 -> estmin  = westmin
         pcprod01 -> icmpro  = wicm
         pcprod01 -> ipipro  = wipi
         if wtipo ="1"
            pcprod01 -> tipest = "MANUFATURADO"
         elseif wtipo ="2"
            pcprod01 -> tipest = "MATERIA-PRIMA"
         endif
         commit
      endif
   else
      aviso(" Produto ja Cadastrado ")
   endif
   aguarde(" Aguarde, organizando arquivos... ")
enddo
select 1
dbsetorder(ordemind)
set softseek on
setcursor(0)
clear
return


func digito(var)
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
wcodpro = val(wcodigo)
return


func procura
select 2
seek wcgcfor
if eof()
   if ! empty(wcgcfor)
      aviso("Fornecedor nao cadastrado.")
   endif
   select 1
   return .f.
else
   wcgcfor = pcforn01 -> cgcfor
   select 1
   return .t.
endif
return resp


func validacao(var)
if var = wembfec
   if wembfec = "CXA" .or. wembfec = "FDO" .or. wembfec = "PCT" .or. wembfec = "UND" .or. wembfec = "SCO" .or. wembfec = "RLO"
      return .t.
   else
      return .f.
   endif
elseif var = wembuni
   if wembuni = "CXA" .or. wembuni = "CPO" .or. wembuni = "VDO" .or. wembuni = "PCA" .or. wembuni = "UND" .or. wembuni = "CJT" .or. wembuni = "LTO" .or. wembuni = "BDJ" .or. wembuni = "LTA" .or. wembuni = "FCO" .or. wembuni = "GFA" .or. wembuni = "PCT"
      return .t.
   else
      return .f.
   endif
elseif var = wundmed
   if wundmed = "ML" .or. wundmed = "PC" .or. wundmed = "MG" .or. wundmed = "GR" .or. wundmed = "KG" .or. wundmed = "MT" .or. wundmed = "UN" .or. wundmed = "LT"
      return .t.
   else
      return .f.
   endif
endif
return


