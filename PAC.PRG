public cor_cab, cor_som, cor, cor_fun, wtela, oldcolor,saida,saida01,v_cod,volta,avis_fech,wtotal,wmes 
oldcolor=setcolor()             &&& Guarda a cor antes da execucao do sistema
setcancel(.f.)
set key 28 to calculadora
set date brit
set dele on
cor_cab="w+/bg"
cor_som="b+/n"
cor_fun="w/b"
cor    ="w+/bg,b/w,,,gr+/b"
wcol1=40
wcol2=40
setcursor(0)
do while ! wcol1 < 0
   set color to w/b
   coluna(wcol1,wcol1-1,chr(176))
   coluna(wcol2,wcol2+1,chr(176))
   set color to w+/b
   central(08,"������������������������������������������������������������������������ͻ")
   central(09,"� ����   ����              ��                                            �")
   central(10,"�  ��     ��                                                             �") 
   central(11,"�  ��     ��  ����  ����  ��� ����   ����  ������  �� ���   �����  ����  �")    
   central(12,"�  ��     ��   ����  ��    ��  ��     �� ���    ��  ������ ���    ��  �� �")    
   central(13,"�  ��     ��   �� �� ��    ��   ��   ��  ���������  ��  ��  ����  ��  �� �")     
   central(14,"�  ��     ��   ��  ����    ��    �� ��    ���       ��        ��� ��  �� �")    
   central(15,"�   �������   ����  ����  ����    ���      ������  ����    �����   ����  �")     
   central(16,"������������������������������������������������������������������������ͼ")        
   set color to gr+/b
   central(20,"Aguarde, inicializando sistema...")
   wcol1=wcol1-2
   wcol2=wcol2+2
enddo
inkey(.5)
*** Arquivo de Fornecedores ***
if ! file ("pcforn01.dbf")
   central(20,"Aguarde, criando arquivos de dados...")
   dbcreate("pcforn01.dbf",;
            {{'cgcfor',[c],14,0},;
             {'razfor',[c],40,0},;
             {'endfor',[c],30,0},;
             {'munfor',[c],30,0},;
             {'estfor',[c],2,0},;
             {'cepfor',[c],9,0},;
             {'telfor',[n],12,0}})
   commit
endif 
if ! file("pcforni1.ntx")           &&& Por CGC do fornecedor
   central(20,"Aguarde, criando arquivos de indice...")
   use pcforn01
   index on cgcfor to pcforni1
endif
if ! file("pcforni2.ntx")           &&& Por Razao Social do Forncedor
   use pcforn01
   index on razfor to pcforni2
endif
*** Arquivo de Produtos ***
if ! file ("pcprod01.dbf")
   dbcreate('pcprod01.dbf',;
            {{'codpro',[n],6,0},;
             {'despro',[c],30,0},;
             {'embfec',[c],3,0},;
             {'quafec',[n],4,0},;
             {'embuni',[c],3,0},;
             {'quauni',[n],4,0},;
             {'undmed',[c],2,0},;
             {'cgcfor',[c],14,0},;
             {'precus',[n],8,2},;
             {'preven',[n],8,2},;
             {'estpro',[n],8,3},;
             {'estmax',[n],8,3},;
             {'estmin',[n],8,3},;
             {'tipest',[c],13,0},;
             {'icmpro',[n],5,2},;
             {'ipipro',[n],5,2},;
             {'marpro',[n],6,2},;
             {'said01',[n],8,3},;
             {'said02',[n],8,3},;
             {'said03',[n],8,3},;
             {'said04',[n],8,3},;
             {'said05',[n],8,3},;
             {'said06',[n],8,3},;
             {'said07',[n],8,3},;
             {'said08',[n],8,3},;
             {'said09',[n],8,3},;
             {'said10',[n],8,3},;
             {'said11',[n],8,3},;
             {'said12',[n],8,3}})
    commit   
endif    
if ! file("pcprodi1.ntx")           &&& Por codigo do produto
   use pcprod01
   index on codpro to pcprodi1
endif
if ! file("pcprodi2.ntx")           &&& Por descricao do produto
   use pcprod01
   index on despro to pcprodi2      
endif
if ! file("pcprodi3.ntx")           &&& Por Fornecedor do produto
   use pcprod01
   index on cgcfor to pcprodi3      
endif
*** Arquivo de Clientes ***
if ! file("pcclie01.dbf")
   dbcreate('pcclie01.dbf',;
            {{'codcli',[n],6,0},;    
             {'cgccli',[c],14,0},;
             {'inscli',[c],15,0},;
             {'nomcli',[c],35,0},;
             {'endcli',[c],30,0},;
             {'baicli',[c],20,0},;
             {'muncli',[c],20,0},;
             {'estcli',[c],2,0},;
             {'foncli',[n],12,0},;
             {'concli',[c],20,0},;
             {'cepcli',[c],9,0}})
   
   commit
endif   
use pcclie01
if !  file("pccliei1.ntx")   
   use pcclie01
   index on codcli to pccliei1      &&& Por codigo do Cliente
endif   
if !  file("pccliei2.ntx")          &&& Por nome do cliente
   use pcclie01
   index on nomcli to pccliei2
endif
if !  file("pccliei3.ntx")          &&& Por CGC do cliente
   use pcclie01
   index on cgccli to pccliei3
endif
if ! file("pccpag01.dbf")
     dbcreate("pccpag01.dbf",;
              {{'num_nfsc',[n],7,0},;
               {'cgc_forn',[c],14,0},;
               {'num_dupl',[n],7,0},;
               {'num_parc',[n],2,0},;
               {'dta_entr',[d],8,0},;
               {'dta_venc',[d],8,0},;
               {'val_nfsc',[n],10,2},;
               {'val_parc',[n],10,2},;
               {'obs_nfsc',[c],20,0},;
               {'tip_entr',[c],1,0}})
     commit
endif
if !  file("pccpagi1.ntx")          &&& Por N� Nota Fiscal
   use pccpag01
   index on num_nfsc to pccpagi1
endif
if !  file("pccpagi2.ntx")          &&& Por data de vencimento
   use pccpag01
   index on dta_venc to pccpagi2
endif
if !  file("pccpagi3.ntx")          &&& Por CGC do fornecedor
   use pccpag01
   index on cgc_forn to pccpagi3
endif
if ! file("pcpgefe1.dbf")
     dbcreate("pcpgefe1.dbf",;
              {{'num_nfsc',[n],7,0},;
               {'cgc_forn',[c],14,0},;
               {'num_dupl',[n],7,0},;
               {'num_parc',[n],2,0},;
               {'dta_entr',[d],8,0},;
               {'dta_venc',[d],8,0},;
               {'dta_pagt',[d],8,0},;
               {'val_nfsc',[n],10,2},;
               {'val_parc',[n],10,2},;
               {'val_pago',[n],10,2},;
               {'obs_nfsc',[c],20,0},;
               {'tip_entr',[c],1,0}})
     commit
endif
if !  file("pcpgefi1.ntx")          &&& Por N� Nota Fiscal
   use pcpgefe1
   index on num_nfsc to pcpgefi1
endif
if !  file("pcpgefi2.ntx")          &&& Por data de pagamento
   use pcpgefe1
   index on dta_pagt to pcpgefi2
endif
if !  file("pcpgefi3.ntx")          &&& Por CGC do fornecedor
   use pcpgefe1
   index on cgc_forn to pcpgefi3
endif
if ! file("pccrec01.dbf")           &&& arquivo de vendas
     dbcreate("pccrec01.dbf",;
              {{'num_nfsc',[n],7,0},;
               {'cgc_clie',[c],14,0},;
               {'cod_clie',[n],6,0},;
               {'num_dupl',[n],7,0},;
               {'num_parc',[n],2,0},;
               {'dta_emis',[d],8,0},;
               {'dta_venc',[d],8,0},;
               {'val_nfsc',[n],10,2},;
               {'val_parc',[n],10,2},;
               {'for_paga',[c],10,0},;
               {'obs_nfsc',[c],20,0},;
               {'tip_said',[c],1,0}})
     commit
endif
if !  file("pccreci1.ntx")          &&& Por N� Nota Fiscal
   use pccrec01
   index on num_nfsc to pccreci1
endif
if !  file("pccreci2.ntx")          &&& Por data de vencimento
   use pccrec01
   index on dta_venc to pccreci2
endif
if !  file("pccreci3.ntx")          
   use pccrec01
   index on cod_clie to pccreci3
endif
if ! file("pccaixa1.dbf")
     dbcreate("pccaixa1.dbf",;
              {{'num_nfsc',[n],7,0},;
               {'cod_clie',[n],6,0},;
               {'num_dupl',[n],7,0},;
               {'num_parc',[n],1,0},;
               {'dta_emis',[d],8,0},;
               {'dta_venc',[d],8,0},;
               {'dta_pagt',[d],8,0},;
               {'val_nfsc',[n],10,2},;
               {'val_parc',[n],10,2},;
               {'val_pago',[n],10,2},;
               {'obs_nfsc',[c],20,0},;
               {'tip_said',[c],1,0}})
     commit
endif
if !  file("pccaixi1.ntx")          &&& Por N� Nota Fiscal
   use pccaixa1
   index on num_nfsc to pccaixi1
endif
if !  file("pccaixi2.ntx")          &&& Por data de pagamento
   use pccaixa1
   index on dta_pagt to pccaixi2
endif
if !  file("pccaixi3.ntx")          &&& Por CGC do fornecedor
   use pccaixa1
   index on cod_clie to pccaixi3
endif

if ! file ("pciteven.dbf")
   dbcreate("pciteven.dbf",;
            {{'num_nfsc',[n],7,0},;
             {'cod_prod',[n],6,0},;
             {'qtd_prod',[n],12,3},;
             {'cod_clie',[n],6,0},;
             {'dta_vend',[d],8,0},;
             {'val_nfsc',[n],10,2}})
   commit
endif
if ! file ("pciteve1.ntx")
   use pciteven
   index on num_nfsc to pciteve1
endif
if ! file ("pciteve2.ntx")
   use pciteven
   index on cod_clie to pciteve2
endif
if ! file ("pciteve3.ntx")
   use pciteven
   index on cod_prod to pciteve3
endif

close all
if ! file ("pciteent.dbf")
   dbcreate("pciteent.dbf",;
            {{'num_nfsc',[n],7,0},;
             {'cod_prod',[n],6,0},;
             {'qtd_prod',[n],12,3},;
             {'pre_entr',[n],8,2},;
             {'cgc_forn',[c],14,0},;
             {'dta_entr',[d],8,0},;
             {'val_nfsc',[n],10,2}})
   commit
endif
if ! file ("pciteen1.ntx")
   use pciteent
   index on num_nfsc to pciteen1
endif
if ! file ("pciteen2.ntx")
   use pciteent
   index on cgc_forn to pciteen2
endif
***** Arquivo de Notas fiscais    //22/10/97
if ! file ("pcnfsc.dbf")
   dbcreate("pcnfsc.dbf",;
           {{'nfsc',[n],7,0}})
   commit
*   use pcnfsc
*     wnota=1
*     append blank
*     replace nfsc with wnota
*   close data
endif
*** Arquivo de Fech.Mensal ****
if ! file ("pcfechme.dbf")
   dbcreate('pcfechme.dbf',;
            {{'dtfech',[c],4,0}})
   commit
endif    
if ! file ("pcfechi1.ntx")
   use pcfechme
   index on dtfech to pcfechi1
endif
if ! file ("pcfemens.dbf")
   dbcreate('pcfemens.dbf',;
            {{'codpro',[n],6,0},;
             {'qtvend',[n],16,3},;
             {'mesfec',[c],4,0}})
    commit   
endif    
close all

****************************************************************************************************
val_data()
fech_mens()
form_tela()
public selecao
selecao = ' '  &&& permite a abertura de diferentes cadastros ao mesmo tempo
do pcmenupr

****************************************************************************************************
proc form_tela
set cent on
set date brit
set wrap on
setcolor("w+/b")
@ 00,00 say space(80)
central(00,"PAC - Programa de Automacao Comercial - Ver.DEMO")
@ 00,67 say date()
setcolor(cor_fun)
@ 01,00,23,79 box repl(chr(176),9)
setcolor(cor)
@ 24,00 say space(80)
save screen to wtela
return

******************************************************************************************
function central(linha,mensagem)
   coluna=(80-(len(mensagem)))/2
   @ linha,coluna say mensagem
return
******************************************************************************************

func rodape(mensroda,opc)
if empty(opc)
   opc=1
endif  
pont :=setcursor()
setcursor(0)
corvelha := setcolor()
setcolor("w+/r")
@ 24,00 say space(80)
col = int(len(mensroda)/2) ;col = 40 - col 
@ 24,col say mensroda 
setcolor(corvelha)
setcursor(pont)
return

************************************************************************************************************************************************
func cabecalho(menscabe)
corvelha = setcolor()
setcolor(cor_fun)
@ 05,00 say repl(chr(176),78)
setcolor("w+/rb")
col = int(len(menscabe)/2) ;col = 40 - col 
@ 05,col say menscabe
setcolor(corvelha)
return

************************************************************************************************************
func confirma(mensconf)
set escape off
cur=setcursor()
setcursor(1)
public wconf
wconf = ' ' 
corvelha = setcolor()
setcolor("w+/r,w+/r")
@ 24,00 say space(80)
col = int(len(mensconf)/2) ;col = 40 - col
@ 24,col say mensconf get wconf pict "!" valid (wconf$ "SN")
read
set escape on
setcolor(corvelha)
setcursor(cur)
return wconf

******************************************************************************************
func aviso(mensaviso)
old_cur=setcursor()
setcursor(0)
tone(300,10)
alert(mensaviso)
setcursor(old_cur)
return

******************************************************************************************
func aguarde(mensaguarde)
corvelha = setcolor()
setcolor("w+/r")
@ 24,00 say space(80)
col = int(len(mensaguarde)/2) ;col = 40 - col 
@ 24,col say mensaguarde
setcolor(corvelha)
return

******************************************************************************************
func boxe(lintop,colesq,linrod,coldir)
velhacor=setcolor()
setcolor(cor_cab)
@ lintop,colesq,linrod,coldir box repl(chr(255),9)
@ lintop,colesq to linrod,coldir
setcolor(cor_som)
@ linrod+1,colesq+1 say repl(chr(176),coldir - colesq)
@ lintop+1,coldir+1,linrod+1,coldir+1 box repl(chr(176),9)
setcolor(velhacor)
return

******************************************************************************************
******* funcoes para rotinas efeito
function linha(ini,fim,txt)
if Empty(txt)
   txt=space(01)
endif
if fim > ini
   for var=ini to fim
       @ var,00 say replicate(txt,80)
   next
else
   for var=ini to fim step -1
       @ var,00 say replicate(txt,80)
   next
endif
return

************************************************************************************************************
function coluna(ini,fim,txt)
if Empty(txt)
   txt=space(01)
endif
if fim > ini
   for wlin=0 to 24
       for var=ini to fim
           @ wlin,var say txt
       next
   next
else
   for wlin=0 to 24
       for var=ini to fim step -1
          @ wlin,var say txt
       next
   next
endif
return
*******************************************************************************************************
proc fech_mens
datfech  = dtoc(date())
diafech  = substr(datfech, -8,2)
wdia     = val(diafech)
if wdia >= 1
   mesfech  = substr(datfech, -5,2)
   anofech  = substr(datfech, -2,2)
   totfech  = mesfech + anofech
   trava    = diafech + mesfech + anofech
   use pcfechme index pcfechi1
   reindex
   if reccount() = 0
      append blank
      pcfechme->dtfech=totfech
      commit
   else
      seek totfech
      if eof()
         avis_fech = .t.
      endif
   endif
*   @ 10,01 say datfech
*   @ 11,01 say diafech
*   @ 12,01 say mesfech
*   @ 13,01 say anofech
*   @ 14,01 say totfech
*   @ 15,01 say wdia
*   inkey(0)
endif
return

********************************************************************************************************************************************
func mes_ext(mesfech)
   if mesfech = "01"
      wmes = "Janeiro"
   elseif mesfech = "02"
      wmes = "Fevereiro"
   elseif mesfech = "03"
      wmes = "Marco"
   elseif mesfech = "04"
      wmes = "Abril"
   elseif mesfech = "05"
      wmes = "Maio"
   elseif mesfech = "06"
      wmes = "Junho"
   elseif mesfech = "07"
      wmes = "Julho"
   elseif mesfech = "08"
      wmes = "Agosto"
   elseif mesfech = "09"
      wmes = "Setembro"
   elseif mesfech = "10"
      wmes = "Outubro"
   elseif mesfech = "11"
      wmes = "Novembro"
   elseif mesfech = "12"
      wmes = "Dezembro"
   endif
return wmes

******************************************************************************************************
Function extens
para numero
N01='UM '
N02='DOIS '
N03='TRES '
N04='QUATRO '
N05='CINCO '
N06='SEIS '
N07='SETE '
N08='OITO '
N09='NOVE '
N00=' '
N10='DEZ '
N11='ONZE '
N12='DOZE '
N13='TREZE '
N14='CATORZE '
N15='QUINZE '
N16='DEZESSEIS '
N17='DEZESSETE '
N18='DEZOITO '
N19='DEZENOVE '
N20='VINTE '
N30='TRINTA '
N40='QUARENTA '
N50='CINQUENTA '
N60='SESSENTA '
N70='SETENTA '
N80='OITENTA '
N90='NOVENTA '
N000=' '
N100='CENTO '
N200='DUZENTOS '
N300='TREZENTOS '
N400='QUATROCENTOS '
N500='QUINHENTOS '
N600='SEISCENTOS '
N700='SETECENTOS '
N800='OITOCENTOS '
N900='NOVECENTOS '
MIL='MIL '
MILHAO='MILHAO '
MILHOES='MILHOES '
MOEDA='REAIS '
MOEDA1='REAL '
CENTAVO='CENTAVO '
CENTAVOS='CENTAVOS '
NUMERO1=STR(NUMERO,13,2)
CENTS=STR((NUMERO-INT(NUMERO))*100,2)
NUMERO=INT(NUMERO)
CONTADOR = 1
P1=SUBSTR(NUMERO1,2,3)
P2=SUBSTR(NUMERO1,5,3)
P3=SUBSTR(NUMERO1,8,3)
P4=CENTS
STORE ' ' TO TEXTO1,TEXTO2,TEXTO3,TEXTO4,LINHA1,LINHA2,LINHA3
IF VAL(P1)>0
   STATUS1=IIF(VAL(P1)>1,'2','1')
ELSE
   STATUS1='0' 
ENDIF
DO WHILE CONTADOR <=4
   ITEM=STR(CONTADOR,1)
   GRUPO='P'+STR(CONTADOR,1)
   EXTENSO=IIF(&GRUPO='000','',LTRIM(&GRUPO))
   DO CASE
      CASE LEN(EXTENSO)=3
           IF EXTENSO='100'
              TEXTO&ITEM=TEXTO&ITEM+'CEM '
              CONTADOR=CONTADOR+1
              loop
           ENDIF
           IF RIGHT(EXTENSO,2)='00'
              TAB='N'+SUBSTR(EXTENSO,1,1)+'00'
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              CONTADOR=CONTADOR+1
              LOOP
           ENDIF
           TAB='N'+LEFT(EXTENSO,1)+'00'
           TEXTO&ITEM=&TAB+'E '
           DEZENA=VAL(RIGHT(EXTENSO,2))
           IF DEZENA<20
              TAB='N'+RIGHT(EXTENSO,2)
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              CONTADOR=CONTADOR+1
              LOOP
           ELSE
              TAB='N'+SUBSTR(EXTENSO,2,1)+'0'
              TEXTO&ITEM=TEXTO&ITEM+&TAB
              TAB='N0'+RIGHT(EXTENSO,1)
              UNIDADE=VAL(RIGHT(EXTENSO,1))
              IF UNIDADE>0
                 TEXTO&ITEM=TEXTO&ITEM +IIF(VAL(EXTENSO)>10,'E ','')
              ENDIF
              TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
           ENDIF
      CASE LEN(EXTENSO)=2
           DEZENA=VAL(RIGHT(EXTENSO,2))
           IF DEZENA<20
              TAB='N'+RIGHT(EXTENSO,2)
    	      TEXTO&ITEM=TEXTO&ITEM+&TAB
	      CONTADOR=CONTADOR+1
	      LOOP
           ELSE
	      TAB='N'+SUBSTR(EXTENSO,1,1)+'0'
	      TEXTO&ITEM=TEXTO&ITEM+&TAB
	      TAB='N0'+RIGHT(EXTENSO,1)
	      UNIDADE1=VAL(RIGHT(EXTENSO,1))
	      IF UNIDADE1>0
	         TEXTO&ITEM=TEXTO&ITEM+'E '
	      ENDIF
	      TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
	   ENDIF
      CASE LEN(EXTENSO)=1
	   TAB='N0'+RIGHT(EXTENSO,1)
	   TEXTO&ITEM=TEXTO&ITEM+IIF(TAB='N00',' ',&TAB)
      OTHERWISE
           TEXTO&ITEM=' '
   ENDCASE
   CONTADOR=CONTADOR+1		           
ENDDO
IF VAL(P1+P2+P3)=0 .AND. VAL(P4)#0
   FINAL=TEXTO4+(IIF(VAL(P4)=1,CENTAVO,CENTAVOS))
ENDIF
FINAL=IIF(LEN(TEXTO1)=0,'',TEXTO1+IIF(STATUS1='1',MILHAO,IIF(STATUS1='2',MILHOES,'')))+IIF(EMPTY(TEXTO2),'',TEXTO2+MIL)+TEXTO3+IIF(VAL(P2+P3)=0,'DE ','')
FINAL=FINAL+IIF(VAL(P1+P2+P3)=0,'',IIF(VAL(P1+P2+P3)=1,MOEDA1,MOEDA))
FINAL=FINAL+IIF(VAL(P4)=0,'',IIF(VAL(P1+P2+P3)=0,'','E ')+TEXTO4+(IIF(VAL(P4)=1,CENTAVO,CENTAVOS)))
 ********************************** AJUSTA EXTENSO***************************
LINHA=80
TEXTO1=FINAL
PINICIAL=1
PFINAL=LINHA
TESTE=.T.
ITEM='1'
IF LEN(TEXTO&ITEM)>LINHA
   DO WHILE VAL(ITEM)<=3
      DO WHILE PFINAL<LEN(TEXTO&ITEM)
         BRANCO=SUBSTR(TEXTO&ITEM,PFINAL,1)
	 IF BRANCO <> ' '
	    PFINAL=PFINAL-1
	    LOOP
	 ELSE
	    EXIT
	 ENDIF
      ENDDO
      LINHA&ITEM=LEFT(TEXTO&ITEM,PFINAL)
      ITEMV=ITEM
      ITEM=STR(VAL(ITEM)+1,1)
      TEXTO&ITEM=RIGHT(TEXTO&ITEMV,LEN(TEXTO&ITEMV)-PFINAL)
    ENDDO
ELSE
    LINHA1=FINAL
ENDIF
LINHA1=LINHA1+REPL('',LINHA-LEN(LINHA1))
LINHA2=LINHA2+REPL('',LINHA-LEN(LINHA2))
LINHA3=LINHA3+REPL('',LINHA-LEN(LINHA3))
retu(linha1+linha2+linha3)
alert(final)
alert(linha1)
alert(linha2)
alert(linha3)

********************************** EXTENSO de DATA ****************************
function extdat
para venci
declare mes[12]
mes[01]='Janeiro '
mes[02]='Fevereiro '
mes[03]='Marco '
mes[04]='Abril '
mes[05]='Maio '
mes[06]='Junho '
mes[07]='Julho '
mes[08]='Agosto '
mes[09]='Setembro '
mes[10]='Outubro '
mes[11]='Novembro '
mes[12]='Dezembro '
dat=dtoc(venci)
data=substr(dat,4,2)
extedata=substr(data,1,2)+' de '+mes[&data]+'de 19'+substr(data,7,2)
mesa=mes[&data]+[de ]+str(year(date()))
retu(mesa)

******************************************************************************************
proc val_data
public term
if date() > ctod("30/09/98")
   if file("c:\windows\system\work.dll")
      erase c:\windows\system\work.dll
   endif
endif
if ! file("c:\windows\system\work.dll")
   term="S"
else
   term="N"
endif

********************************************************************************************
proc efeito
set color to
set cursor off
lin1=0
lin2=24
col1=0
col2=80
do while .t.
   linha(lin1,lin1+1)
   coluna(col1,col1+6)
   linha(lin2,lin2-1)
   coluna(col2,col2-6)
   inkey(.1)
   lin1=lin1+2
   lin2=lin2-2
   col1=col1+7
   col2=col2-7
   if lin1>13
      exit
   endif
enddo
@ 12,40 say chr(15)
inkey(.2)
cls
set color to w+
cls
@ 01,00 say "  PAC - Programa de Automacao Comercial / Outubro de 1997"
@ 02,00 SAY "  Update: Agosto/98 para ****** ***** Ltda."
@ 23,79 say " "
close all
clear memory
@ 23,79 say " "
quit
*EOF(PAC)



*****************
** Calculadora **
*****************
proc calculadora
   private l_cor
   l_cor:= SetColor()
   if (Type("XXL") = "U")
      public xxl
      xxl:= 0
   endif
   if (Type("XXC") = "U")
      public xxc
      xxc:= 55
   endif
   if (Type("XXV") = "U")
      public xxv
      xxv:= ""
   endif
   if (Type("XXT") = "U")
      public xxt
      xxt:= 0
   endif
   if (Type("XXK") = "U")
      public xxk
      xxk:= 0
   endif
   if (Type("XXG") = "U")
      public xxg
      xxg:= 0
   endif
   if (Type("XXO") = "U")
      public xxo
      xxo:= "="
   endif
   if (Type("XXD") = "U")
      public xxd
      xxd:= 2
   endif
   private t_calk, m_calklin, m_calkcol, m_calkcor, t_visor
   m_calklin:= Row()  
   m_calkcol:= Col()
   m_calkcor:= SetColor()
   t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
   calk_show()
   if (Type("XXVISOR") = "U")
      public xxvisor
   else
      RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
   endif
   do while (.T.)
      InKey(0)
      xxk:= LastKey()
      if (xxk == 13)
         xxk:= 61
      endif
      do case
      case xxk == 27
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         @ m_calklin, m_calkcol say ""
         set color to (m_calkcor)
         f_limpakey()
         set color to (l_cor)
         return
      case Chr(xxk) $ "0123456789."
         xxv:= xxv + Chr(xxk)
         calk_showv()
      case Chr(xxk) $ "+-*/="
         calk_showo()
         if (Chr(xxk) $ "+-*/" .AND. Chr(xxg) = "=")
            xxv:= alltrim(Str(xxt, 15, xxd))
            calk_showv()
            calk_showo()
         elseif (xxo = "=")
            xxt:= Val(xxv)
         else
            calk_faz()
         endif
         if (Chr(xxk) = "=")
            calk_jlin()
            xxv:= alltrim(Str(xxt, 15, xxd))
            calk_showv()
         endif
         xxv:= ""
         xxo:= Chr(xxk)
         calk_jlin()
         calk_showv()
      case Chr(xxk) $ "Cc"
         xxv:= ""
         xxt:= 0
         xxk:= 0
         xxg:= 0
         xxo:= "="
         calk_show()
      case Chr(xxk) $ "Ii"
         if (SubStr(xxv, 1, 1) = "-")
            xxv:= SubStr(xxv, 2, Len(xxv))
         else
            xxv:= "-" + xxv
         endif
         calk_showv()
      case Chr(xxk) $ "Ee"
         xxv:= ""
         calk_showv()
      case Chr(xxk) $ "Xx"
         keyboard Chr(21) + Chr(25) + alltrim(Str(xxt, 15, xxd))
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         @ m_calklin, m_calkcol say ""
         set color to (m_calkcor)
         return
      case Chr(xxk) $ "Dd"
         xxd:= xxd + 1
         if (xxd == 4)
            xxd:= 0
         endif
         calk_showv()
      case xxk == 5
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxl:= xxl - iif(xxl > 0, 1, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 24
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxl:= xxl + iif(xxl + 19 < 24, 1, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 19
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxc:= xxc - iif(xxc > 1, 2, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      case xxk == 4
         xxvisor:= SaveScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23)
         RestScreen(xxl, xxc, xxl + 19, xxc + 24, t_calk)
         xxc:= xxc + iif(xxc + 24 < 78, 2, 0)
         t_calk:= SaveScreen(xxl, xxc, xxl + 19, xxc + 24)
         calk_show()
         RestScreen(xxl + 1, xxc + 1, xxl + 4, xxc + 23, xxvisor)
      endcase
      xxg:= xxk
   enddo


********************************
function FKMAX

   return 40

********************************
procedure CALK_SHOW
   setcolor("w+/b")
   @ xxl + 0, xxc say  "�����������������������Ŀ"
   @ xxl + 1, xxc say  "�                       �"
   @ xxl + 2, xxc say  "�                       �"
   @ xxl + 3, xxc say  "�                       �"
   @ xxl + 4, xxc say  "�                       �"
   @ xxl + 5, xxc say  "�����������������������Ĵ"
   @ xxl + 6, xxc say  "�  X  �  D  �  C  �  E  �"
   @ xxl + 7, xxc say  "�����������������������Ĵ"
   @ xxl + 8, xxc say  "�  7  �  8  �  9  �  +  �"
   @ xxl + 9, xxc say  "�����������������������Ĵ"
   @ xxl + 10, xxc say "�  4  �  5  �  6  �  -  �"
   @ xxl + 11, xxc say "�����������������������Ĵ"
   @ xxl + 12, xxc say "�  1  �  2  �  3  �  *  �"
   @ xxl + 13, xxc say "�����������������������Ĵ"
   @ xxl + 14, xxc say "�  0  �  I  � = ٳ  /  �"
   @ xxl + 15, xxc say "�������������������������"


*   @ xxl + 0, xxc say  "�������������������������"
*   @ xxl + 1, xxc say  "�                       �"
*   @ xxl + 2, xxc say  "�                       �"
*   @ xxl + 3, xxc say  "�                       �"
*   @ xxl + 4, xxc say  "�                       �"
*   @ xxl + 5, xxc say  "�������������������������"
*   @ xxl + 6, xxc say  "�����������������������Ŀ"
*   @ xxl + 7, xxc say  "� Esc �  X  �  C  �  E  �"
*   @ xxl + 8, xxc say  "�����������������������Ĵ"
*   @ xxl + 9, xxc say  "�  7  �  8  �  9  �  +  �"
*   @ xxl + 10, xxc say "�����������������������Ĵ"
*   @ xxl + 11, xxc say "�  4  �  5  �  6  �  -  �"
*   @ xxl + 12, xxc say "�����������������������Ĵ"
*   @ xxl + 13, xxc say "�  1  �  2  �  3  �  *  �"
*   @ xxl + 14, xxc say "�����������������������Ĵ"
*   @ xxl + 15, xxc say "�  0  �  .  � = ٳ  /  �"
*   @ xxl + 16, xxc say "�������������������������"
*   @ xxl + 17, xxc say "�����������������������ͻ"
*   @ xxl + 18, xxc say "�  " + Chr(26) + " �   �I +/-�  D  �"
*   @ xxl + 19, xxc say "�����������������������ͼ"
   calk_showv()
   return

********************************
function F_LIMPAKEY

   keyboard Chr(255)
   InKey()
   return .T.

********************************
procedure CALK_JLIN
                                   
   Scroll(xxl + 1, xxc + 1, xxl + 4, xxc + 23, 1)
   return

********************************
procedure CALK_SHOWO

   @ xxl + 4, xxc + 22 say Chr(xxk)
   return

********************************

procedure CALK_SHOWV

   @ xxl + 4, xxc + 1 say Space(23)
   @ xxl + 4, xxc + 1 say Round(Val(xxv), xxd) picture ;
      "999,999,999,999." + Replicate("9", xxd)
   return

********************************
procedure CALK_FAZ

   do case
   case xxo = "+"
      xxt:= xxt + Val(xxv)
   case xxo = "-"
      xxt:= xxt - Val(xxv)
   case xxo = "*"
      xxt:= xxt * Val(xxv)
   case xxo = "/"
      xxt:= xxt / iif(Val(xxv) != 0, Val(xxv), 1)
   endcase
   return

