boxe(07,00,21,79)
cabecalho(" Atualiza‡Æo dos Precos dos Produtos ")
rodape("Alt+I/A/E  ENTER-Seleciona F2-Codigo F3-Descri‡ao "+chr(24)+" "+chr(25)+" ESC-Fim")
select 1
Use pcprod01 index pcprodi1,pcprodi2
select 2
use pcforn01 index pcforni1
select 1
set filter to tipest="MANUFATURADO"
set dele on
set softseek on
declare V1[16],V2[16],V3[16]
V1[1]="CODPRO"
V1[2]="DESPRO"
V1[3]="EMBFEC"
V1[4]="QUAFEC"
V1[5]="EMBUNI"
V1[6]="QUAUNI"
V1[7]="UNDMED"
V1[8]="CGCFOR"
V1[9]="PRECUS"
v1[10]="PREVEN"
v1[11]="ESTPRO"
v1[12]="ESTMAX"
v1[13]="ESTMIN"
v1[14]="TIPEST"
v1[15]="ICMPRO"
v1[16]="IPIPRO"
V2[1]="@R 99999-9"
V2[2]="@!"                
V2[3]="@!"                
V2[4]="9999"
V2[5]="@!"
V2[6]="9999"
V2[7]="@!"
V2[8]="@R 99.999.999/9999-99"
V2[9]="@E 9,999.99"
V2[10]="@E 9,999.99"
V2[11]="9999.999"
V2[12]="9999.999"
V2[13]="9999.999"
v2[14]="@!"
V2[15]="99.99"
v2[16]="99.99"
V3[1]="Codigo PLU"
V3[2]="Descri‡ao"         
V3[3]="Emb.Fechada"       
V3[4]="Quant.Emb.Fech."
V3[5]="Emb.Unit ria"
V3[6]="Quant.Emb.Unit."
V3[7]="Unid.Medida"
V3[8]="Fornecedor"
V3[9]="Pre‡o de Custo"
V3[10]="Pre‡o de Venda"
V3[11]="Estoq.Atual"
V3[12]="Estoq.Max."
V3[13]="Estoq.Min."
v3[14]="Tipo"
V3[15]="ICMS"
v3[16]="IPI"
dbedit(08,01,20,78,V1,"pccustos",V2,V3,.T.)
FUNCTION pccustos
PARAMETERS MODO
save screen to telapro1
IF MODO=4
   IF LASTKEY()==27
      set softseek off
      close data
      return(0)
   elseif lastkey()==13
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      else
         atualiza()
      endif
   elseif lastkey()==279
      do pcprodin
   elseif lastkey()==286
      if codpro=0
         aviso("Impossivel efetuar operacao")
      else
         do pcprodal
      endif
   elseif lastkey()==274
      if reccount()=0
         aviso("Impossivel efetuar operacao")
      else
         do pcprodex
      endif
   elseif lastkey()==-1
      buscprocod()
   elseif lastkey()==-2
      buscprodes()
   endif
   restore screen from telapro1
   return(2)
endif
return 1



proc atualiza()
save screen to tela01
setcursor(1)
form_tela()
cabecalho(" Atualiza‡Æo do Preco do Produto ")
boxe(07,00,11,79)
boxe(11,00,17,28)
rodape(" ESC-Fim ")
do while .t.
   setcolor(cor)
   @ 08,01 say "Codigo....:"
   @ 08,20 say "Descricao.:"
   @ 08,62 say "Estoque:"
   @ 09,00 to 09,79
   @ 09,00 say chr(195)
   @ 09,79 say chr(180)
   @ 10,01 say "Preco de Venda Atual..:"
   @ 10,31 say "Preco de Custo Atual..:"
   @ 10,62 say "Margem(%):"
   @ 11,00 say chr(195)
   @ 11,28 say "ÂÄ"
   setcolor("gr+/b")
   @ 08,12 say pcprod01-> codpro pict "99999-9"
   @ 08,31 say pcprod01-> despro
   @ 08,70 say pcprod01-> estpro pict "9999.999"
   @ 10,24 say pcprod01-> preven pict "@E 999.99"
   @ 10,54 say pcprod01-> precus pict "@E 999.99"
   @ 10,72 say ((pcprod01->preven/pcprod01->precus)-1)* 100 pict "999.99"
   wpreven=pcprod01-> preven
   wprecus=pcprod01-> precus
   wipipro=pcprod01-> ipipro
   wicmpro=pcprod01-> icmpro
   wmarpro=pcprod01-> marpro
   *wipi=(wprecus*(wmarpro/100+1)*(wipipro/100+1))-(wprecus*(wmarpro/100+1))
   *@ 17,18 say wipi pict "@E 999.99"
   setcolor(cor)
   @ 12,01 say "ICMS...........:" get wicmpro pict "99.99"
   @ 13,01 say "IPI............:" get wipipro pict "99.99" valid(pcatu(wipipro,.t.))
   @ 14,01 say "Margem (%).....:" get wmarpro pict "999.99" valid(pcatu(wmarpro,.t.))
   @ 15,01 say "Preco de Custo.:" get wprecus pict "@E 999.99" valid(pcatu(wprecus,.t.))
   @ 16,01 say "Preco de Venda.:" get wpreven pict "@E 999.99"
   *@ 17,01 say "Valor do IPI...:" 
   read
   if lastkey()==27
      exit
   endif
   confirma("Confirma atualizacoes? <S/N>")
   if wconf="S"
      rodape("Aguarde, organizando arquivos...")
      pcprod01-> icmpro = wicmpro
      pcprod01-> ipipro = wipipro
      pcprod01-> preven = wpreven
      pcprod01-> precus = wprecus
      pcprod01-> marpro = wmarpro
      commit
   endif
   exit
enddo
setcursor(0)
rest screen from tela01
return 1

func pcatu(var)
if var=wprecus
   wpreven=(wprecus*(wmarpro/100+1)*(wipipro/100+1))
   *wipi=(wprecus*(wmarpro/100+1)*(wipipro/100+1))-(wprecus*(wmarpro/100+1))
   setcolor("gr+/b")
   @ 16,18 say wpreven pict "@E 999.99"
   *@ 17,18 say wipi pict "@E 999.99"
   setcolor(cor)
elseif var=wmarpro
   setcolor("gr+/b")
   *wipi=(wprecus*(wmarpro/100+1)*(wipipro/100+1))-(wprecus*(wmarpro/100+1))
   wpreven=(wprecus*(wmarpro/100+1)*(wipipro/100+1))
   @ 16,18 say wpreven pict "@E 999.99"
   setcolor(cor)
elseif var=wipipro
   wpreven=(wprecus*(wmarpro/100+1)*(wipipro/100+1))
   *wipi=(wprecus*(wmarpro/100+1)*(wipipro/100+1))-(wprecus*(wmarpro/100+1))
   setcolor("gr+/b")
   @ 16,18 say wpreven pict "@E 999.99"
   *@ 17,18 say wipi    pict "@E 999.99"
   setcolor(cor)
endif
return .t.
