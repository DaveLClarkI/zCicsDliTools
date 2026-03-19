* $$ JOB JNM=AADLITMS,DISP=D,CLASS=T                                    0000010
// JOB    ASSEMBLE & CATALOG BMS MAPSET DLITMS0                         0000020
* STEP # 1 - CATALOG MAPSET SOURCE                                      00000300
// LIBDEF SL,TO=USRSL2,TEMP                                             0000040
// EXEC MAINT,SIZE=AUTO                                                 0000050
        CATALS A.DLITMS0                                                00000600
        BKEND                                                           00000700
DLIT    TITLE  'D L I T M S 0   -   M A I N   I / O   M A P S E T   F OX00000800
                R   D L I T P G M'                                      00000900
DLITMS0 DFHMSD TYPE=&SYSPARM,                                          X00001000
               STORAGE=AUTO,                                           X00001100
               CTRL=(FREEKB,FRSET),                                    X00001200
               DATA=FIELD,                                             X00001300
               EXTATT=NO,                                              X00001400
               LANG=COBOL,                                             X00001500
               MODE=INOUT,                                             X00001600
               TERM=3270-2,                                            X00001700
               TIOAPFX=YES                                              00001800
*                                                                       00001900
        PRINT  ON,GEN                                                   00002000
        TITLE  'S C H E M A P   -   I / O   M A P   F O R   " P S B   RX00002100
                E Q U E S T   S C R E E N "'                            00002200
SCHEMAP DFHMDI SIZE=(24,80),                                           X00002300
               JUSTIFY=LEFT                                             00002400
        PRINT  ON,NOGEN                                                 00002500
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00002600
               INITIAL='C L A R K E   D I V I S I O N   -  '            00002700
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00002800
               INITIAL='C O O P E R   I N D U S T R I E S'              00002900
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00003000
               INITIAL='DL/I DOS/VS "CALL"'                             00003100
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00003200
               INITIAL='ON-LINE'                                        00003300
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00003400
               INITIAL='TEST APPLICATION'                               00003500
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00003600
        DFHMDF POS=(04,01),LENGTH=30,ATTRB=(ASKIP,NORM),               X00003700
               INITIAL='Written by: Dave L. Clark, S/P'                 00003800
        DFHMDF POS=(04,58),LENGTH=22,ATTRB=(ASKIP,NORM),               X00003900
               INITIAL='Program Version: 02.03'                         00004000
        DFHMDF POS=(05,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00004100
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00004200
        DFHMDF POS=(07,01),LENGTH=42,ATTRB=(ASKIP,NORM),               X00004300
               INITIAL='This transaction is intended to be used to'     00004400
        DFHMDF POS=(07,44),LENGTH=04,ATTRB=(ASKIP,BRT),                X00004500
               INITIAL='test'                                           00004600
        DFHMDF POS=(07,49),LENGTH=31,ATTRB=(ASKIP,NORM),               X00004700
               INITIAL='sequences of DL/I calls (as if '                00004800
        DFHMDF POS=(08,01),LENGTH=40,ATTRB=(ASKIP,NORM),               X00004900
               INITIAL='they were being made from an application'       00005000
        DFHMDF POS=(08,42),LENGTH=31,ATTRB=(ASKIP,NORM),               X00005100
               INITIAL='program) in order to facilitate'                00005200
        DFHMDF POS=(08,74),LENGTH=06,ATTRB=(ASKIP,BRT),                X00005300
               INITIAL='some  '                                         00005400
        DFHMDF POS=(09,01),LENGTH=21,ATTRB=(ASKIP,NORM),               X00005500
               INITIAL='ease in the effort of'                          00005600
        DFHMDF POS=(09,23),LENGTH=11,ATTRB=(ASKIP,BRT),                X00005700
               INITIAL='programming'                                    00005800
        DFHMDF POS=(09,35),LENGTH=03,ATTRB=(ASKIP,NORM),               X00005900
               INITIAL='and'                                            00006000
        DFHMDF POS=(09,39),LENGTH=09,ATTRB=(ASKIP,BRT),                X00006100
               INITIAL='debugging'                                      00006200
        DFHMDF POS=(09,49),LENGTH=31,ATTRB=(ASKIP,NORM),               X00006300
               INITIAL='these same DL/I calls.  This   '                00006400
        DFHMDF POS=(10,01),LENGTH=12,ATTRB=(ASKIP,NORM),               X00006500
               INITIAL='program does'                                   00006600
        DFHMDF POS=(10,14),LENGTH=03,ATTRB=(ASKIP,BRT),                X00006700
               INITIAL='not'                                            00006800
        DFHMDF POS=(10,18),LENGTH=11,ATTRB=(ASKIP,NORM),               X00006900
               INITIAL='handle DL/I'                                    00007000
        DFHMDF POS=(10,30),LENGTH=12,ATTRB=(ASKIP,BRT),                X00007100
               INITIAL='system calls'                                   00007200
        DFHMDF POS=(10,43),LENGTH=06,ATTRB=(ASKIP,NORM),               X00007300
               INITIAL='or SSA'                                         00007400
        DFHMDF POS=(10,50),LENGTH=12,ATTRB=(ASKIP,BRT),                X00007500
               INITIAL='command code'                                   00007600
        DFHMDF POS=(10,63),LENGTH=17,ATTRB=(ASKIP,NORM),               X00007700
               INITIAL='formats.  It also'                              00007800
        DFHMDF POS=(11,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00007900
               INITIAL='can'                                            00008000
        DFHMDF POS=(11,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00008100
               INITIAL='only'                                           00008200
        DFHMDF POS=(11,10),LENGTH=28,ATTRB=(ASKIP,NORM),               X00008300
               INITIAL='handle key field lengths, as'                   00008400
        DFHMDF POS=(11,39),LENGTH=31,ATTRB=(ASKIP,NORM),               X00008500
               INITIAL='defined in the DBD, to a max of'                00008600
        DFHMDF POS=(11,71),LENGTH=09,ATTRB=(ASKIP,BRT),                X00008700
               INITIAL='120.     '                                      00008800
        DFHMDF POS=(12,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00008900
        DFHMDF POS=(13,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00009000
        DFHMDF POS=(14,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00009100
        DFHMDF POS=(15,01),LENGTH=21,ATTRB=(ASKIP,NORM),               X00009200
               INITIAL='Enter the name of the'                          00009300
        DFHMDF POS=(15,23),LENGTH=03,ATTRB=(ASKIP,BRT),                X00009400
               INITIAL='PSB'                                            00009500
        DFHMDF POS=(15,27),LENGTH=08,ATTRB=(ASKIP,NORM),               X00009600
               INITIAL='you wish'                                       00009700
        DFHMDF POS=(15,36),LENGTH=09,ATTRB=(ASKIP,BRT),                X00009800
               INITIAL='scheduled'                                      00009900
        DFHMDF POS=(15,46),LENGTH=22,ATTRB=(ASKIP,NORM),               X00010000
               INITIAL='for this test session:'                         00010100
        DFHMDF POS=(16,01),LENGTH=36,ATTRB=(ASKIP,NORM),               X00010200
               INITIAL='(If omitted, a schedule attempt will'           00010300
        DFHMDF POS=(16,38),LENGTH=30,ATTRB=(ASKIP,NORM),               X00010400
               INITIAL='be made on a PSB with the name'                 00010500
        DFHMDF POS=(16,69),LENGTH=09,ATTRB=(ASKIP,BRT),                X00010600
               INITIAL='"CICSPSB"'                                      00010700
        DFHMDF POS=(16,79),LENGTH=01,ATTRB=(ASKIP,NORM),               X00010800
               INITIAL=')'                                              00010900
        DFHMDF POS=(17,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011000
        DFHMDF POS=(18,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011100
        DFHMDF POS=(19,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011200
PSBNAME DFHMDF POS=(20,01),LENGTH=08,ATTRB=(IC,UNPROT,BRT,FSET)         00011300
MAPCHCK DFHMDF POS=(20,10),LENGTH=02,ATTRB=(ASKIP,DRK,FSET),           X00011400
               INITIAL='OK'                                             00011500
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011600
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011700
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00011800
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00011900
               INITIAL='PF:'                                            00012000
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00012100
               INITIAL='1/13'                                           00012200
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00012300
               INITIAL='Help  '                                         00012400
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00012500
               INITIAL='3/15'                                           00012600
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00012700
               INITIAL='Return  '                                       00012800
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00012900
               INITIAL='    '                                           00013000
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00013100
               INITIAL='       '                                        00013200
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00013300
               INITIAL='ENTER:'                                         00013400
        DFHMDF POS=(24,57),LENGTH=08,ATTRB=(ASKIP,NORM),               X00013500
               INITIAL='Schedule'                                       00013600
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00013700
               INITIAL='CLEAR:'                                         00013800
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00013900
               INITIAL='Erase '                                         00014000
*                                                                       00014100
        PRINT  ON,GEN                                                   00014200
        TITLE  'P C B S M A P   -   O U T P U T   M A P   F O R   " P CX00014300
                B   S T A T U S   D I S P L A Y "'                      00014400
PCBSMAP DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00014500
        PRINT  ON,NOGEN                                                 00014600
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00014700
               INITIAL='C L A R K E   D I V I S I O N   -  '            00014800
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00014900
               INITIAL='C O O P E R   I N D U S T R I E S'              00015000
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00015100
               INITIAL='DL/I DOS/VS "CALL"'                             00015200
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00015300
               INITIAL='ON-LINE'                                        00015400
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00015500
               INITIAL='TEST APPLICATION'                               00015600
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00015700
        DFHMDF POS=(04,01),LENGTH=39,ATTRB=(ASKIP,NORM),               X00015800
               INITIAL='  PCB  Database  Opt   DL/I  CICS/VS   '        00015900
        DFHMDF POS=(04,41),LENGTH=39,ATTRB=(ASKIP,NORM),               X00016000
               INITIAL='   PCB  Database  Opt   DL/I  CICS/VS  '        00016100
        DFHMDF POS=(05,01),LENGTH=39,ATTRB=(ASKIP,NORM),               X00016200
               INITIAL='  ---  --------  ----  ----  -------   '        00016300
        DFHMDF POS=(05,41),LENGTH=39,ATTRB=(ASKIP,NORM),               X00016400
               INITIAL='   ---  --------  ----  ----  -------  '        00016500
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00016600
        DFHMDF POS=(07,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00016700
        DFHMDF POS=(08,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00016800
        DFHMDF POS=(09,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00016900
        DFHMDF POS=(10,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017000
        DFHMDF POS=(11,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017100
        DFHMDF POS=(12,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017200
        DFHMDF POS=(13,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017300
        DFHMDF POS=(14,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017400
        DFHMDF POS=(15,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017500
        DFHMDF POS=(16,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017600
        DFHMDF POS=(17,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017700
        DFHMDF POS=(18,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017800
        DFHMDF POS=(19,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00017900
        DFHMDF POS=(20,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00018000
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00018100
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00018200
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00018300
        DFHMDF POS=(24,01),LENGTH=28,ATTRB=(ASKIP,BRT),                X00018400
               INITIAL='Status checking in progress,'                   00018500
        DFHMDF POS=(24,30),LENGTH=18,ATTRB=(ASKIP,BRT),                X00018600
               INITIAL='please stand by...'                             00018700
*                                                                       00018800
        PRINT  ON,GEN                                                   00018900
        TITLE  'P A R M M A P   -   I / O   M A P   F O R   " P A R M SX00019000
                  R E Q U E S T   S C R E E N "'                        00019100
PARMMAP DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00019200
        PRINT  ON,NOGEN                                                 00019300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00019400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00019500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00019600
               INITIAL='C O O P E R   I N D U S T R I E S'              00019700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00019800
               INITIAL='DL/I DOS/VS "CALL"'                             00019900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00020000
               INITIAL='ON-LINE'                                        00020100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00020200
               INITIAL='TEST APPLICATION'                               00020300
        DFHMDF POS=(03,01),LENGTH=04,ATTRB=(ASKIP,NORM),               X00020400
               INITIAL='PSB='                                           00020500
PSBHOLD DFHMDF POS=(03,06),LENGTH=08,ATTRB=(ASKIP,BRT,FSET),           X00020600
               INITIAL='        '                                       00020700
PCBHOLD DFHMDF POS=(03,15),LENGTH=02,ATTRB=(ASKIP,BRT,FSET),           X00020800
               INITIAL='  ',PICOUT='99'                                 00020900
        DFHMDF POS=(04,24),LENGTH=25,ATTRB=(ASKIP,NORM),               X00021000
               INITIAL='(COUNT)  FUNCTION  PCB   '                      00021100
        DFHMDF POS=(04,50),LENGTH=30,ATTRB=(ASKIP,NORM),               X00021200
               INITIAL='next page      enter below    '                 00021300
        DFHMDF POS=(05,01),LENGTH=22,ATTRB=(ASKIP,BRT),                X00021400
               INITIAL='CALL  ''CBLTDLI''  USING'                       00021500
        DFHMDF POS=(05,24),LENGTH=01,ATTRB=(ASKIP,NORM),               X00021600
               INITIAL='<'                                              00021700
PARMCNT DFHMDF POS=(05,26),LENGTH=03,ATTRB=(IC,UNPROT,BRT,FSET),       X00021800
               JUSTIFY=(RIGHT,ZERO),PICOUT='999'                        00021900
        DFHMDF POS=(05,30),LENGTH=03,ATTRB=(ASKIP,NORM),               X00022000
               INITIAL='> <'                                            00022100
FUNCCDE DFHMDF POS=(05,34),LENGTH=04,ATTRB=(UNPROT,BRT,FSET)            00022200
        DFHMDF POS=(05,39),LENGTH=03,ATTRB=(ASKIP,NORM),               X00022300
               INITIAL='> <'                                            00022400
PCBNUMB DFHMDF POS=(05,43),LENGTH=03,ATTRB=(UNPROT,BRT,FSET),          X00022500
               JUSTIFY=(RIGHT,ZERO),PICOUT='999'                        00022600
        DFHMDF POS=(05,47),LENGTH=01,ATTRB=(ASKIP,NORM),               X00022700
               INITIAL='>'                                              00022800
        DFHMDF POS=(05,49),LENGTH=31,ATTRB=(ASKIP,BRT),                X00022900
               INITIAL='SEG-IO-AREA  SEARCH-ARGUMENTS. '                00023000
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00023100
DBDINPT DFHMDF POS=(06,41),LENGTH=08,ATTRB=(ASKIP,DRK,FSET),           X00023200
               INITIAL='DBDNAME?'                                       00023300
        DFHMDF POS=(07,01),LENGTH=13,ATTRB=(ASKIP,NORM),               X00023400
               INITIAL='Segment Name:'                                  00023500
SEGNAM1 DFHMDF POS=(07,15),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00023600
        DFHMDF POS=(07,24),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00023700
        DFHMDF POS=(07,26),LENGTH=15,ATTRB=(ASKIP,NORM),               X00023800
               INITIAL='Key Field Name:'                                00023900
KEYNAM1 DFHMDF POS=(07,42),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00024000
        DFHMDF POS=(07,51),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00024100
        DFHMDF POS=(07,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00024200
               INITIAL='Relational Operator:'                           00024300
RELOPR1 DFHMDF POS=(07,74),LENGTH=02,ATTRB=(UNPROT,BRT,FSET)            00024400
        DFHMDF POS=(07,77),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00024500
        DFHMDF POS=(08,01),LENGTH=19,ATTRB=(ASKIP,NORM),               X00024600
               INITIAL='Key Field Contents:'                            00024700
KEYVAL1 DFHMDF POS=(08,21),LENGTH=120,ATTRB=(UNPROT,BRT,FSET)           00024800
        DFHMDF POS=(09,62),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00024900
        DFHMDF POS=(10,01),LENGTH=13,ATTRB=(ASKIP,NORM),               X00025000
               INITIAL='Segment Name:'                                  00025100
SEGNAM2 DFHMDF POS=(10,15),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00025200
        DFHMDF POS=(10,24),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00025300
        DFHMDF POS=(10,26),LENGTH=15,ATTRB=(ASKIP,NORM),               X00025400
               INITIAL='Key Field Name:'                                00025500
KEYNAM2 DFHMDF POS=(10,42),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00025600
        DFHMDF POS=(10,51),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00025700
        DFHMDF POS=(10,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00025800
               INITIAL='Relational Operator:'                           00025900
RELOPR2 DFHMDF POS=(10,74),LENGTH=02,ATTRB=(UNPROT,BRT,FSET)            00026000
        DFHMDF POS=(10,77),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00026100
        DFHMDF POS=(11,01),LENGTH=19,ATTRB=(ASKIP,NORM),               X00026200
               INITIAL='Key Field Contents:'                            00026300
KEYVAL2 DFHMDF POS=(11,21),LENGTH=120,ATTRB=(UNPROT,BRT,FSET)           00026400
        DFHMDF POS=(12,62),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00026500
        DFHMDF POS=(13,01),LENGTH=13,ATTRB=(ASKIP,NORM),               X00026600
               INITIAL='Segment Name:'                                  00026700
SEGNAM3 DFHMDF POS=(13,15),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00026800
        DFHMDF POS=(13,24),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00026900
        DFHMDF POS=(13,26),LENGTH=15,ATTRB=(ASKIP,NORM),               X00027000
               INITIAL='Key Field Name:'                                00027100
KEYNAM3 DFHMDF POS=(13,42),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00027200
        DFHMDF POS=(13,51),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00027300
        DFHMDF POS=(13,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00027400
               INITIAL='Relational Operator:'                           00027500
RELOPR3 DFHMDF POS=(13,74),LENGTH=02,ATTRB=(UNPROT,BRT,FSET)            00027600
        DFHMDF POS=(13,77),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00027700
        DFHMDF POS=(14,01),LENGTH=19,ATTRB=(ASKIP,NORM),               X00027800
               INITIAL='Key Field Contents:'                            00027900
KEYVAL3 DFHMDF POS=(14,21),LENGTH=120,ATTRB=(UNPROT,BRT,FSET)           00028000
        DFHMDF POS=(15,62),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00028100
        DFHMDF POS=(16,01),LENGTH=13,ATTRB=(ASKIP,NORM),               X00028200
               INITIAL='Segment Name:'                                  00028300
SEGNAM4 DFHMDF POS=(16,15),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00028400
        DFHMDF POS=(16,24),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00028500
        DFHMDF POS=(16,26),LENGTH=15,ATTRB=(ASKIP,NORM),               X00028600
               INITIAL='Key Field Name:'                                00028700
KEYNAM4 DFHMDF POS=(16,42),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00028800
        DFHMDF POS=(16,51),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00028900
        DFHMDF POS=(16,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00029000
               INITIAL='Relational Operator:'                           00029100
RELOPR4 DFHMDF POS=(16,74),LENGTH=02,ATTRB=(UNPROT,BRT,FSET)            00029200
        DFHMDF POS=(16,77),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00029300
        DFHMDF POS=(17,01),LENGTH=19,ATTRB=(ASKIP,NORM),               X00029400
               INITIAL='Key Field Contents:'                            00029500
KEYVAL4 DFHMDF POS=(17,21),LENGTH=120,ATTRB=(UNPROT,BRT,FSET)           00029600
        DFHMDF POS=(18,62),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00029700
        DFHMDF POS=(19,01),LENGTH=13,ATTRB=(ASKIP,NORM),               X00029800
               INITIAL='Segment Name:'                                  00029900
SEGNAM5 DFHMDF POS=(19,15),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00030000
        DFHMDF POS=(19,24),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00030100
        DFHMDF POS=(19,26),LENGTH=15,ATTRB=(ASKIP,NORM),               X00030200
               INITIAL='Key Field Name:'                                00030300
KEYNAM5 DFHMDF POS=(19,42),LENGTH=08,ATTRB=(UNPROT,BRT,FSET)            00030400
        DFHMDF POS=(19,51),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00030500
        DFHMDF POS=(19,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00030600
               INITIAL='Relational Operator:'                           00030700
RELOPR5 DFHMDF POS=(19,74),LENGTH=02,ATTRB=(UNPROT,BRT,FSET)            00030800
        DFHMDF POS=(19,77),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00030900
        DFHMDF POS=(20,01),LENGTH=19,ATTRB=(ASKIP,NORM),               X00031000
               INITIAL='Key Field Contents:'                            00031100
KEYVAL5 DFHMDF POS=(20,21),LENGTH=120,ATTRB=(UNPROT,BRT,FSET)           00031200
        DFHMDF POS=(21,62),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00031300
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00031400
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00031500
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00031600
               INITIAL='PF:'                                            00031700
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00031800
               INITIAL='1/13'                                           00031900
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00032000
               INITIAL='Help  '                                         00032100
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00032200
               INITIAL='3/15'                                           00032300
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00032400
               INITIAL='Return  '                                       00032500
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00032600
               INITIAL='    '                                           00032700
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00032800
               INITIAL='       '                                        00032900
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00033000
               INITIAL='ENTER:'                                         00033100
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00033200
               INITIAL='Execute'                                        00033300
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00033400
               INITIAL='CLEAR:'                                         00033500
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00033600
               INITIAL='Erase '                                         00033700
*                                                                       00033800
        PRINT  ON,GEN                                                   00033900
        TITLE  'D S P L M A P   -   I / O   M A P   F O R   " R E S U LX00034000
                T S   D I S P L A Y   S C R E E N "'                    00034100
DSPLMAP DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00034200
        PRINT  ON,NOGEN                                                 00034300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00034400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00034500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00034600
               INITIAL='C O O P E R   I N D U S T R I E S'              00034700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00034800
               INITIAL='DL/I DOS/VS "CALL"'                             00034900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00035000
               INITIAL='ON-LINE'                                        00035100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00035200
               INITIAL='TEST APPLICATION'                               00035300
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00035400
        DFHMDF POS=(04,01),LENGTH=14,ATTRB=(ASKIP,NORM),               X00035500
               INITIAL='Function Code:'                                 00035600
FNCHOLD DFHMDF POS=(04,16),LENGTH=04,ATTRB=(IC,UNPROT,BRT,FSET)         00035700
        DFHMDF POS=(04,21),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00035800
        DFHMDF POS=(04,23),LENGTH=12,ATTRB=(ASKIP,NORM),               X00035900
               INITIAL='Status Code:'                                   00036000
RETCODE DFHMDF POS=(04,36),LENGTH=02,ATTRB=(ASKIP,BRT,FSET),           X00036100
               INITIAL='  '                                             00036200
        DFHMDF POS=(04,41),LENGTH=09,ATTRB=(ASKIP,NORM),               X00036300
               INITIAL='DBD Name:'                                      00036400
DBDNAME DFHMDF POS=(04,51),LENGTH=08,ATTRB=(ASKIP,BRT,FSET),           X00036500
               INITIAL='        '                                       00036600
        DFHMDF POS=(04,62),LENGTH=09,ATTRB=(ASKIP,NORM),               X00036700
               INITIAL='Seg Name:'                                      00036800
SEGNAME DFHMDF POS=(04,72),LENGTH=08,ATTRB=(ASKIP,BRT,FSET),           X00036900
               INITIAL='        '                                       00037000
        DFHMDF POS=(05,01),LENGTH=25,ATTRB=(ASKIP,BRT),                X00037100
               INITIAL='Segment Search Arguments:'                      00037200
        DFHMDF POS=(05,29),LENGTH=22,ATTRB=(ASKIP,NORM),               X00037300
               INITIAL='(Segment Level Number:'                         00037400
LVLNUMB DFHMDF POS=(05,52),LENGTH=02,ATTRB=(ASKIP,BRT,FSET),           X00037500
               INITIAL='  '                                             00037600
        DFHMDF POS=(05,55),LENGTH=01,ATTRB=(ASKIP,NORM),               X00037700
               INITIAL=')'                                              00037800
SSAIOA1 DFHMDF POS=(05,80),LENGTH=79,ATTRB=(ASKIP,NORM,FSET)            00037900
SSAIOA2 DFHMDF POS=(06,80),LENGTH=79,ATTRB=(ASKIP,NORM,FSET)            00038000
SSAIOA3 DFHMDF POS=(07,80),LENGTH=79,ATTRB=(ASKIP,NORM,FSET)            00038100
SSAIOA4 DFHMDF POS=(08,80),LENGTH=79,ATTRB=(ASKIP,NORM,FSET)            00038200
SSAIOA5 DFHMDF POS=(09,80),LENGTH=79,ATTRB=(ASKIP,NORM,FSET)            00038300
        DFHMDF POS=(11,01),LENGTH=19,ATTRB=(ASKIP,BRT),                X00038400
               INITIAL='Key Feed Back Area:'                            00038500
        DFHMDF POS=(11,23),LENGTH=27,ATTRB=(ASKIP,NORM),               X00038600
               INITIAL='(Key Feed Back Area Length:'                    00038700
KFBLENG DFHMDF POS=(11,51),LENGTH=03,ATTRB=(ASKIP,BRT,FSET),           X00038800
               INITIAL='   ',PICOUT='999'                               00038900
        DFHMDF POS=(11,55),LENGTH=01,ATTRB=(ASKIP,NORM),               X00039000
               INITIAL=')'                                              00039100
KFBAREA DFHMDF POS=(11,80),LENGTH=240,ATTRB=(ASKIP,NORM,FSET)           00039200
        DFHMDF POS=(15,01),LENGTH=31,ATTRB=(ASKIP,BRT),                X00039300
               INITIAL='Segment I/O Area (dump format):'                00039400
        DFHMDF POS=(15,35),LENGTH=25,ATTRB=(ASKIP,NORM),               X00039500
               INITIAL='(Segment I/O Area Length:'                      00039600
SEGLENG DFHMDF POS=(15,61),LENGTH=04,ATTRB=(ASKIP,BRT,FSET),           X00039700
               INITIAL='    ',PICOUT='9999'                             00039800
        DFHMDF POS=(15,66),LENGTH=01,ATTRB=(ASKIP,NORM),               X00039900
               INITIAL=')'                                              00040000
HEXOFF1 DFHMDF POS=(15,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00040100
HXWRD11 DFHMDF POS=(16,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00040200
HXWRD12 DFHMDF POS=(16,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00040300
        DFHMDF POS=(16,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00040400
HXWRD13 DFHMDF POS=(16,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00040500
HXWRD14 DFHMDF POS=(16,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00040600
        DFHMDF POS=(16,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00040700
ASTER11 DFHMDF POS=(16,51),LENGTH=01,ATTRB=(PROT,NORM)                  00040800
CHDSPL1 DFHMDF POS=(16,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00040900
ASTER12 DFHMDF POS=(16,70),LENGTH=01,ATTRB=(PROT,NORM)                  00041000
CHROFF1 DFHMDF POS=(16,74),LENGTH=05,ATTRB=(ASKIP,NORM,FSET),          X00041100
               PICOUT='9(5)'                                            00041200
HEXOFF2 DFHMDF POS=(16,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00041300
HXWRD21 DFHMDF POS=(17,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00041400
HXWRD22 DFHMDF POS=(17,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00041500
        DFHMDF POS=(17,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00041600
HXWRD23 DFHMDF POS=(17,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00041700
HXWRD24 DFHMDF POS=(17,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00041800
        DFHMDF POS=(17,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00041900
ASTER21 DFHMDF POS=(17,51),LENGTH=01,ATTRB=(PROT,NORM)                  00042000
CHDSPL2 DFHMDF POS=(17,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00042100
ASTER22 DFHMDF POS=(17,70),LENGTH=01,ATTRB=(PROT,NORM)                  00042200
CHROFF2 DFHMDF POS=(17,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00042300
               PICOUT='9(5)'                                            00042400
HEXOFF3 DFHMDF POS=(17,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00042500
HXWRD31 DFHMDF POS=(18,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00042600
HXWRD32 DFHMDF POS=(18,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00042700
        DFHMDF POS=(18,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00042800
HXWRD33 DFHMDF POS=(18,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00042900
HXWRD34 DFHMDF POS=(18,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00043000
        DFHMDF POS=(18,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00043100
ASTER31 DFHMDF POS=(18,51),LENGTH=01,ATTRB=(PROT,NORM)                  00043200
CHDSPL3 DFHMDF POS=(18,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00043300
ASTER32 DFHMDF POS=(18,70),LENGTH=01,ATTRB=(PROT,NORM)                  00043400
CHROFF3 DFHMDF POS=(18,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00043500
               PICOUT='9(5)'                                            00043600
HEXOFF4 DFHMDF POS=(18,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00043700
HXWRD41 DFHMDF POS=(19,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00043800
HXWRD42 DFHMDF POS=(19,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00043900
        DFHMDF POS=(19,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00044000
HXWRD43 DFHMDF POS=(19,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00044100
HXWRD44 DFHMDF POS=(19,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00044200
        DFHMDF POS=(19,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00044300
ASTER41 DFHMDF POS=(19,51),LENGTH=01,ATTRB=(PROT,NORM)                  00044400
CHDSPL4 DFHMDF POS=(19,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00044500
ASTER42 DFHMDF POS=(19,70),LENGTH=01,ATTRB=(PROT,NORM)                  00044600
CHROFF4 DFHMDF POS=(19,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00044700
               PICOUT='9(5)'                                            00044800
HEXOFF5 DFHMDF POS=(19,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00044900
HXWRD51 DFHMDF POS=(20,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00045000
HXWRD52 DFHMDF POS=(20,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00045100
        DFHMDF POS=(20,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00045200
HXWRD53 DFHMDF POS=(20,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00045300
HXWRD54 DFHMDF POS=(20,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00045400
        DFHMDF POS=(20,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00045500
ASTER51 DFHMDF POS=(20,51),LENGTH=01,ATTRB=(PROT,NORM)                  00045600
CHDSPL5 DFHMDF POS=(20,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00045700
ASTER52 DFHMDF POS=(20,70),LENGTH=01,ATTRB=(PROT,NORM)                  00045800
CHROFF5 DFHMDF POS=(20,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00045900
               PICOUT='9(5)'                                            00046000
HEXOFF6 DFHMDF POS=(20,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00046100
HXWRD61 DFHMDF POS=(21,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00046200
HXWRD62 DFHMDF POS=(21,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00046300
        DFHMDF POS=(21,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00046400
HXWRD63 DFHMDF POS=(21,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00046500
HXWRD64 DFHMDF POS=(21,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00046600
        DFHMDF POS=(21,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00046700
ASTER61 DFHMDF POS=(21,51),LENGTH=01,ATTRB=(PROT,NORM)                  00046800
CHDSPL6 DFHMDF POS=(21,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00046900
ASTER62 DFHMDF POS=(21,70),LENGTH=01,ATTRB=(PROT,NORM)                  00047000
CHROFF6 DFHMDF POS=(21,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00047100
               PICOUT='9(5)'                                            00047200
HEXOFF7 DFHMDF POS=(21,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00047300
HXWRD71 DFHMDF POS=(22,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00047400
HXWRD72 DFHMDF POS=(22,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00047500
        DFHMDF POS=(22,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00047600
HXWRD73 DFHMDF POS=(22,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00047700
HXWRD74 DFHMDF POS=(22,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00047800
        DFHMDF POS=(22,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00047900
ASTER71 DFHMDF POS=(22,51),LENGTH=01,ATTRB=(PROT,NORM)                  00048000
CHDSPL7 DFHMDF POS=(22,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00048100
ASTER72 DFHMDF POS=(22,70),LENGTH=01,ATTRB=(PROT,NORM)                  00048200
CHROFF7 DFHMDF POS=(22,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00048300
               PICOUT='9(5)'                                            00048400
HEXOFF8 DFHMDF POS=(22,80),LENGTH=06,ATTRB=(ASKIP,NORM)                 00048500
HXWRD81 DFHMDF POS=(23,10),LENGTH=08,ATTRB=(ASKIP,NORM)                 00048600
HXWRD82 DFHMDF POS=(23,19),LENGTH=08,ATTRB=(ASKIP,NORM)                 00048700
        DFHMDF POS=(23,28),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00048800
HXWRD83 DFHMDF POS=(23,30),LENGTH=08,ATTRB=(ASKIP,NORM)                 00048900
HXWRD84 DFHMDF POS=(23,39),LENGTH=08,ATTRB=(ASKIP,NORM)                 00049000
        DFHMDF POS=(23,48),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00049100
ASTER81 DFHMDF POS=(23,51),LENGTH=01,ATTRB=(PROT,NORM)                  00049200
CHDSPL8 DFHMDF POS=(23,53),LENGTH=16,ATTRB=(ASKIP,NORM)                 00049300
ASTER82 DFHMDF POS=(23,70),LENGTH=01,ATTRB=(PROT,NORM)                  00049400
CHROFF8 DFHMDF POS=(23,74),LENGTH=05,ATTRB=(ASKIP,NORM),               X00049500
               PICOUT='9(5)'                                            00049600
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00049700
               INITIAL='PF:'                                            00049800
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00049900
               INITIAL='3/15'                                           00050000
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00050100
               INITIAL='Return'                                         00050200
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00050300
               INITIAL='7/19'                                           00050400
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00050500
               INITIAL='Backward'                                       00050600
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00050700
               INITIAL='8/20'                                           00050800
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00050900
               INITIAL='Forward'                                        00051000
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00051100
               INITIAL='ENTER:'                                         00051200
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00051300
               INITIAL='Execute'                                        00051400
        DFHMDF POS=(24,66),LENGTH=06,ATTRB=(ASKIP,BRT),                X00051500
               INITIAL='CLEAR:'                                         00051600
        DFHMDF POS=(24,73),LENGTH=07,ATTRB=(ASKIP,NORM),               X00051700
               INITIAL='Refresh'                                        00051800
*                                                                       00051900
        PRINT  ON,GEN                                                   00052000
        TITLE  'D L I T M S 0   -   M A I N   I / O   M A P S E T   F OX00052100
                R   D L I T P G M'                                      00052200
        DFHMSD TYPE=FINAL                                               00052300
        BKEND                                                           00052400
/*                                                                      0005250
* STEP # 2 - DFHMSD TYPE=MAP                                            00052600
// LIBDEF CL,TO=USRCL5,TEMP                                             0005270
// OPTION SYSPARM='MAP',CATAL,NOXREF                                    0005280
   PHASE  DLITMS0,*                                                     00052900
// EXEC   ASSEMBLY,SIZE=256K                                            0005300
   COPY   DLITMS0                                                       00053100
   END                                                                  00053200
/*                                                                      0005330
// EXEC LNKEDT                                                          0005340
/*                                                                      0005350
* STEP # 3 - DFHMSD TYPE=DSECT                                          00053600
// LIBDEF SL,TO=USRSL2,TEMP                                             0005370
// ASSGN  SYS000,00D                                                    0005380
// EXEC   PROC=$$CMPOUT                                                 0005390
// OPTION SYSPARM='DSECT',DECK,NOLIST                                   0005400
// EXEC   ASSEMBLY,SIZE=256K                                            0005410
   PUNCH  '   CATALS C.DLITMS0'                                         00054200
   COPY   DLITMS0                                                       00054300
   END                                                                  00054400
/*                                                                      0005450
   CLOSE  SYSPCH,SYS000                                                 00054600
// ASSGN  SYS000,00C                                                    0005470
// EXEC   PROC=$$CMPIN                                                  0005480
// EXEC   MAINT,SIZE=AUTO                                               0005490
/*                                                                      0005500
   CLOSE  SYSIPT,SYS000                                                 00055100
/&                                                                      0005520
* $$ EOJ                                                                0005530
