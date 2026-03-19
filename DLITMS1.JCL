* $$ JOB JNM=AADLITMS,DISP=D,CLASS=T                                    0000010
// JOB    ASSEMBLE & CATALOG BMS MAPSET DLITMS1                         0000020
* STEP # 1 - CATALOG MAPSET SOURCE                                      00000300
// LIBDEF SL,TO=USRSL2,TEMP                                             0000040
// EXEC MAINT,SIZE=AUTO                                                 0000050
        CATALS A.DLITMS1                                                00000600
        BKEND                                                           00000700
DLIT    TITLE  'D L I T M S 1   -   M A I N   H E L P / E R R O R   M AX00000800
                P S E T   F O R   D L I T P G M'                        00000900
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
        TITLE  'H E L P 1 0 0   -   H E L P   M A P   F O R   " P S B  X00002100
                R E Q U E S T   S C R E E N "'                          00002200
HELP100 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00002300
        PRINT  ON,NOGEN                                                 00002400
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00002500
               INITIAL='C L A R K E   D I V I S I O N   -  '            00002600
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00002700
               INITIAL='C O O P E R   I N D U S T R I E S'              00002800
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00002900
               INITIAL='DL/I DOS/VS "CALL"'                             00003000
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00003100
               INITIAL='ON-LINE'                                        00003200
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00003300
               INITIAL='TEST APPLICATION'                               00003400
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00003500
        DFHMDF POS=(04,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00003600
               INITIAL='Screen: '                                       00003700
        DFHMDF POS=(04,10),LENGTH=22,ATTRB=(ASKIP,NORM),               X00003800
               INITIAL='PSB REQUEST SCREEN    '                         00003900
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00004000
               INITIAL='Question: '                                     00004100
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00004200
               INITIAL='Will you please tell me a little more about thiX00004300
               s program?           '                                   00004400
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00004500
        DFHMDF POS=(07,01),LENGTH=24,ATTRB=(ASKIP,NORM),               X00004600
               INITIAL='This program consists of'                       00004700
        DFHMDF POS=(07,26),LENGTH=04,ATTRB=(ASKIP,BRT),                X00004800
               INITIAL='four'                                           00004900
        DFHMDF POS=(07,31),LENGTH=31,ATTRB=(ASKIP,NORM),               X00005000
               INITIAL='function screens, as follows:'                  00005100
        DFHMDF POS=(08,01),LENGTH=29,ATTRB=(ASKIP,NORM),               X00005200
               INITIAL='For all screens listed below,'                  00005300
        DFHMDF POS=(08,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00005400
               INITIAL='PF1/13  '                                       00005500
        DFHMDF POS=(08,40),LENGTH=24,ATTRB=(ASKIP,NORM),               X00005600
               INITIAL='= Display an appropriate'                       00005700
        DFHMDF POS=(08,65),LENGTH=06,ATTRB=(ASKIP,BRT),                X00005800
               INITIAL='"HELP"'                                         00005900
        DFHMDF POS=(08,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00006000
               INITIAL='screen  '                                       00006100
        DFHMDF POS=(09,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00006200
               INITIAL='1) '                                            00006300
        DFHMDF POS=(09,05),LENGTH=25,ATTRB=(ASKIP,NORM),               X00006400
               INITIAL='PSB REQUEST SCREEN -     '                      00006500
        DFHMDF POS=(09,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00006600
               INITIAL='PF3/15  '                                       00006700
        DFHMDF POS=(09,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00006800
               INITIAL='='                                              00006900
        DFHMDF POS=(09,42),LENGTH=04,ATTRB=(ASKIP,BRT),                X00007000
               INITIAL='Quit'                                           00007100
        DFHMDF POS=(09,47),LENGTH=33,ATTRB=(ASKIP,NORM),               X00007200
               INITIAL='the transaction                  '              00007300
        DFHMDF POS=(10,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00007400
               INITIAL='ENTER   '                                       00007500
        DFHMDF POS=(10,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00007600
               INITIAL='='                                              00007700
        DFHMDF POS=(10,42),LENGTH=08,ATTRB=(ASKIP,BRT),                X00007800
               INITIAL='Schedule'                                       00007900
        DFHMDF POS=(10,51),LENGTH=13,ATTRB=(ASKIP,NORM),               X00008000
               INITIAL='the specified'                                  00008100
        DFHMDF POS=(10,65),LENGTH=15,ATTRB=(ASKIP,BRT),                X00008200
               INITIAL='PSB            '                                00008300
        DFHMDF POS=(11,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00008400
               INITIAL='CLEAR   '                                       00008500
        DFHMDF POS=(11,40),LENGTH=29,ATTRB=(ASKIP,NORM),               X00008600
               INITIAL='= Redisplay with input fields'                  00008700
        DFHMDF POS=(11,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00008800
               INITIAL='erased    '                                     00008900
        DFHMDF POS=(12,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00009000
               INITIAL='2) '                                            00009100
        DFHMDF POS=(12,05),LENGTH=25,ATTRB=(ASKIP,NORM),               X00009200
               INITIAL='PCB STATUS DISPLAY -     '                      00009300
        DFHMDF POS=(12,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00009400
               INITIAL='PF3/15  '                                       00009500
        DFHMDF POS=(12,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00009600
               INITIAL='='                                              00009700
        DFHMDF POS=(12,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00009800
               INITIAL='Return'                                         00009900
        DFHMDF POS=(12,49),LENGTH=31,ATTRB=(ASKIP,NORM),               X00010000
               INITIAL='to the previous screen         '                00010100
        DFHMDF POS=(13,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00010200
               INITIAL='ENTER   '                                       00010300
        DFHMDF POS=(13,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00010400
               INITIAL='='                                              00010500
        DFHMDF POS=(13,42),LENGTH=08,ATTRB=(ASKIP,BRT),                X00010600
               INITIAL='Continue'                                       00010700
        DFHMDF POS=(13,51),LENGTH=29,ATTRB=(ASKIP,NORM),               X00010800
               INITIAL='on to the next screen        '                  00010900
        DFHMDF POS=(14,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00011000
               INITIAL='CLEAR   '                                       00011100
        DFHMDF POS=(14,40),LENGTH=22,ATTRB=(ASKIP,NORM),               X00011200
               INITIAL='= Redisplay the screen'                         00011300
        DFHMDF POS=(14,63),LENGTH=17,ATTRB=(ASKIP,BRT),                X00011400
               INITIAL='unaltered        '                              00011500
        DFHMDF POS=(15,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00011600
               INITIAL='3) '                                            00011700
        DFHMDF POS=(15,05),LENGTH=25,ATTRB=(ASKIP,NORM),               X00011800
               INITIAL='PARMS REQUEST SCREEN -   '                      00011900
        DFHMDF POS=(15,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00012000
               INITIAL='PF3/15  '                                       00012100
        DFHMDF POS=(15,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00012200
               INITIAL='='                                              00012300
        DFHMDF POS=(15,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00012400
               INITIAL='Return'                                         00012500
        DFHMDF POS=(15,49),LENGTH=31,ATTRB=(ASKIP,NORM),               X00012600
               INITIAL='to the previous screen         '                00012700
        DFHMDF POS=(16,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00012800
               INITIAL='ENTER   '                                       00012900
        DFHMDF POS=(16,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00013000
               INITIAL='='                                              00013100
        DFHMDF POS=(16,42),LENGTH=07,ATTRB=(ASKIP,BRT),                X00013200
               INITIAL='Execute'                                        00013300
        DFHMDF POS=(16,50),LENGTH=03,ATTRB=(ASKIP,NORM),               X00013400
               INITIAL='the'                                            00013500
        DFHMDF POS=(16,54),LENGTH=04,ATTRB=(ASKIP,BRT),                X00013600
               INITIAL='CALL'                                           00013700
        DFHMDF POS=(16,59),LENGTH=21,ATTRB=(ASKIP,NORM),               X00013800
               INITIAL='as shown             '                          00013900
        DFHMDF POS=(17,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00014000
               INITIAL='CLEAR   '                                       00014100
        DFHMDF POS=(17,40),LENGTH=29,ATTRB=(ASKIP,NORM),               X00014200
               INITIAL='= Redisplay with input fields'                  00014300
        DFHMDF POS=(17,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00014400
               INITIAL='erased    '                                     00014500
        DFHMDF POS=(18,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00014600
               INITIAL='4) '                                            00014700
        DFHMDF POS=(18,05),LENGTH=25,ATTRB=(ASKIP,NORM),               X00014800
               INITIAL='RESULTS DISPLAY SCREEN - '                      00014900
        DFHMDF POS=(18,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00015000
               INITIAL='PF3/15  '                                       00015100
        DFHMDF POS=(18,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00015200
               INITIAL='='                                              00015300
        DFHMDF POS=(18,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00015400
               INITIAL='Return'                                         00015500
        DFHMDF POS=(18,49),LENGTH=09,ATTRB=(ASKIP,NORM),               X00015600
               INITIAL='to screen'                                      00015700
        DFHMDF POS=(18,59),LENGTH=02,ATTRB=(ASKIP,BRT),                X00015800
               INITIAL='#3'                                             00015900
        DFHMDF POS=(18,62),LENGTH=18,ATTRB=(ASKIP,NORM),               X00016000
               INITIAL='(SEG I/O is saved)'                             00016100
        DFHMDF POS=(19,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00016200
               INITIAL='PF7/19  '                                       00016300
        DFHMDF POS=(19,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00016400
               INITIAL='='                                              00016500
        DFHMDF POS=(19,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00016600
               INITIAL='Scroll'                                         00016700
        DFHMDF POS=(19,49),LENGTH=20,ATTRB=(ASKIP,NORM),               X00016800
               INITIAL='the SEGMENT I/O AREA'                           00016900
        DFHMDF POS=(19,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00017000
               INITIAL='backward  '                                     00017100
        DFHMDF POS=(20,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00017200
               INITIAL='PF8/20  '                                       00017300
        DFHMDF POS=(20,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00017400
               INITIAL='='                                              00017500
        DFHMDF POS=(20,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00017600
               INITIAL='Scroll'                                         00017700
        DFHMDF POS=(20,49),LENGTH=20,ATTRB=(ASKIP,NORM),               X00017800
               INITIAL='the SEGMENT I/O AREA'                           00017900
        DFHMDF POS=(20,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00018000
               INITIAL='forward   '                                     00018100
        DFHMDF POS=(21,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00018200
               INITIAL='ENTER   '                                       00018300
        DFHMDF POS=(21,40),LENGTH=01,ATTRB=(ASKIP,NORM),               X00018400
               INITIAL='='                                              00018500
        DFHMDF POS=(21,42),LENGTH=10,ATTRB=(ASKIP,BRT),                X00018600
               INITIAL='Re-execute'                                     00018700
        DFHMDF POS=(21,53),LENGTH=14,ATTRB=(ASKIP,NORM),               X00018800
               INITIAL='the CALL using'                                 00018900
        DFHMDF POS=(21,68),LENGTH=04,ATTRB=(ASKIP,BRT),                X00019000
               INITIAL='same'                                           00019100
        DFHMDF POS=(21,73),LENGTH=07,ATTRB=(ASKIP,NORM),               X00019200
               INITIAL='SSAs   '                                        00019300
        DFHMDF POS=(22,31),LENGTH=08,ATTRB=(ASKIP,BRT),                X00019400
               INITIAL='CLEAR   '                                       00019500
        DFHMDF POS=(22,40),LENGTH=29,ATTRB=(ASKIP,NORM),               X00019600
               INITIAL='= Redisplay with input fields'                  00019700
        DFHMDF POS=(22,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00019800
               INITIAL='refreshed '                                     00019900
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00020000
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00020100
               INITIAL='PF:'                                            00020200
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00020300
               INITIAL='3/15'                                           00020400
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00020500
               INITIAL='Return'                                         00020600
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00020700
               INITIAL='    '                                           00020800
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00020900
               INITIAL='        '                                       00021000
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00021100
               INITIAL='    '                                           00021200
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00021300
               INITIAL='       '                                        00021400
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00021500
               INITIAL='ENTER:'                                         00021600
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00021700
               INITIAL='Return '                                        00021800
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00021900
               INITIAL='CLEAR:'                                         00022000
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00022100
               INITIAL='Return'                                         00022200
*                                                                       00022300
        PRINT  ON,GEN                                                   00022400
        TITLE  'H E L P 2 0 0   -   H E L P   M A P   F O R   " P C B  X00022500
                S T A T U S   D I S P L A Y "   S C R E E N'            00022600
HELP200 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00022700
        PRINT  ON,NOGEN                                                 00022800
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00022900
               INITIAL='C L A R K E   D I V I S I O N   -  '            00023000
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00023100
               INITIAL='C O O P E R   I N D U S T R I E S'              00023200
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00023300
               INITIAL='DL/I DOS/VS "CALL"'                             00023400
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00023500
               INITIAL='ON-LINE'                                        00023600
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00023700
               INITIAL='TEST APPLICATION'                               00023800
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00023900
        DFHMDF POS=(04,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00024000
               INITIAL='Screen: '                                       00024100
        DFHMDF POS=(04,10),LENGTH=22,ATTRB=(ASKIP,NORM),               X00024200
               INITIAL='PCB STATUS DISPLAY    '                         00024300
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00024400
               INITIAL='Question: '                                     00024500
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00024600
               INITIAL='Will you please tell me a little more about thiX00024700
               s screen?            '                                   00024800
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00024900
        DFHMDF POS=(07,01),LENGTH=22,ATTRB=(ASKIP,NORM),               X00025000
               INITIAL='This screen is used to'                         00025100
        DFHMDF POS=(07,24),LENGTH=07,ATTRB=(ASKIP,BRT),                X00025200
               INITIAL='display'                                        00025300
        DFHMDF POS=(07,32),LENGTH=21,ATTRB=(ASKIP,NORM),               X00025400
               INITIAL='a number of pieces of'                          00025500
        DFHMDF POS=(07,54),LENGTH=11,ATTRB=(ASKIP,BRT),                X00025600
               INITIAL='information'                                    00025700
        DFHMDF POS=(07,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00025800
               INITIAL='concerning the'                                 00025900
        DFHMDF POS=(08,01),LENGTH=07,ATTRB=(ASKIP,BRT),                X00026000
               INITIAL='number,'                                        00026100
        DFHMDF POS=(08,09),LENGTH=15,ATTRB=(ASKIP,BRT),                X00026200
               INITIAL='DBD associated,'                                00026300
        DFHMDF POS=(08,25),LENGTH=19,ATTRB=(ASKIP,BRT),                X00026400
               INITIAL='processing options,'                            00026500
        DFHMDF POS=(08,45),LENGTH=03,ATTRB=(ASKIP,NORM),               X00026600
               INITIAL='and'                                            00026700
        DFHMDF POS=(08,49),LENGTH=06,ATTRB=(ASKIP,BRT),                X00026800
               INITIAL='status'                                         00026900
        DFHMDF POS=(08,56),LENGTH=02,ATTRB=(ASKIP,NORM),               X00027000
               INITIAL='of'                                             00027100
        DFHMDF POS=(08,59),LENGTH=04,ATTRB=(ASKIP,BRT),                X00027200
               INITIAL='PCBs'                                           00027300
        DFHMDF POS=(08,64),LENGTH=04,ATTRB=(ASKIP,NORM),               X00027400
               INITIAL='in a'                                           00027500
        DFHMDF POS=(08,69),LENGTH=05,ATTRB=(ASKIP,BRT),                X00027600
               INITIAL='PSB. '                                          00027700
        DFHMDF POS=(08,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00027800
               INITIAL='In  '                                           00027900
        DFHMDF POS=(09,01),LENGTH=20,ATTRB=(ASKIP,NORM),               X00028000
               INITIAL='conjunction with the'                           00028100
        DFHMDF POS=(09,22),LENGTH=06,ATTRB=(ASKIP,BRT),                X00028200
               INITIAL='limits'                                         00028300
        DFHMDF POS=(09,29),LENGTH=06,ATTRB=(ASKIP,NORM),               X00028400
               INITIAL='of the'                                         00028500
        DFHMDF POS=(09,36),LENGTH=08,ATTRB=(ASKIP,BRT),                X00028600
               INITIAL='program,'                                       00028700
        DFHMDF POS=(09,45),LENGTH=11,ATTRB=(ASKIP,NORM),               X00028800
               INITIAL='this screen'                                    00028900
        DFHMDF POS=(09,57),LENGTH=07,ATTRB=(ASKIP,BRT),                X00029000
               INITIAL='queries'                                        00029100
        DFHMDF POS=(09,65),LENGTH=05,ATTRB=(ASKIP,NORM),               X00029200
               INITIAL='up to'                                          00029300
        DFHMDF POS=(09,71),LENGTH=02,ATTRB=(ASKIP,BRT),                X00029400
               INITIAL='32'                                             00029500
        DFHMDF POS=(09,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00029600
               INITIAL='PCBs  '                                         00029700
        DFHMDF POS=(10,01),LENGTH=20,ATTRB=(ASKIP,NORM),               X00029800
               INITIAL='out of the currently'                           00029900
        DFHMDF POS=(10,22),LENGTH=13,ATTRB=(ASKIP,NORM),               X00030000
               INITIAL='scheduled PSB'                                  00030100
        DFHMDF POS=(10,36),LENGTH=10,ATTRB=(ASKIP,BRT),                X00030200
               INITIAL='displaying'                                     00030300
        DFHMDF POS=(10,47),LENGTH=04,ATTRB=(ASKIP,NORM),               X00030400
               INITIAL='it''s'                                          00030500
        DFHMDF POS=(10,52),LENGTH=08,ATTRB=(ASKIP,BRT),                X00030600
               INITIAL='findings'                                       00030700
        DFHMDF POS=(10,61),LENGTH=19,ATTRB=(ASKIP,NORM),               X00030800
               INITIAL='as discussed in the'                            00030900
        DFHMDF POS=(11,01),LENGTH=27,ATTRB=(ASKIP,NORM),               X00031000
               INITIAL='following information about'                    00031100
        DFHMDF POS=(11,29),LENGTH=04,ATTRB=(ASKIP,BRT),                X00031200
               INITIAL='each '                                          00031300
        DFHMDF POS=(11,35),LENGTH=20,ATTRB=(ASKIP,NORM),               X00031400
               INITIAL='field on the screen:'                           00031500
        DFHMDF POS=(12,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00031600
        DFHMDF POS=(13,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00031700
               INITIAL='PCB'                                            00031800
        DFHMDF POS=(13,05),LENGTH=10,ATTRB=(ASKIP,NORM),               X00031900
               INITIAL='..........'                                     00032000
        DFHMDF POS=(13,16),LENGTH=10,ATTRB=(ASKIP,NORM),               X00032100
               INITIAL='Displays a'                                     00032200
        DFHMDF POS=(13,27),LENGTH=10,ATTRB=(ASKIP,BRT),                X00032300
               INITIAL='sequential'                                     00032400
        DFHMDF POS=(13,38),LENGTH=11,ATTRB=(ASKIP,NORM),               X00032500
               INITIAL='number from'                                    00032600
        DFHMDF POS=(13,50),LENGTH=02,ATTRB=(ASKIP,BRT),                X00032700
               INITIAL='01'                                             00032800
        DFHMDF POS=(13,53),LENGTH=04,ATTRB=(ASKIP,NORM),               X00032900
               INITIAL='thru'                                           00033000
        DFHMDF POS=(13,58),LENGTH=02,ATTRB=(ASKIP,BRT),                X00033100
               INITIAL='32'                                             00033200
        DFHMDF POS=(13,61),LENGTH=07,ATTRB=(ASKIP,NORM),               X00033300
               INITIAL='(or the'                                        00033400
        DFHMDF POS=(13,69),LENGTH=11,ATTRB=(ASKIP,BRT),                X00033500
               INITIAL='maximum    '                                    00033600
        DFHMDF POS=(14,16),LENGTH=15,ATTRB=(ASKIP,NORM),               X00033700
               INITIAL='number of PCBs,'                                00033800
        DFHMDF POS=(14,32),LENGTH=09,ATTRB=(ASKIP,BRT),                X00033900
               INITIAL='whichever'                                      00034000
        DFHMDF POS=(14,42),LENGTH=18,ATTRB=(ASKIP,NORM),               X00034100
               INITIAL='comes first) which'                             00034200
        DFHMDF POS=(14,61),LENGTH=11,ATTRB=(ASKIP,BRT),                X00034300
               INITIAL='corresponds'                                    00034400
        DFHMDF POS=(14,73),LENGTH=07,ATTRB=(ASKIP,NORM),               X00034500
               INITIAL='to the '                                        00034600
        DFHMDF POS=(15,16),LENGTH=10,ATTRB=(ASKIP,NORM),               X00034700
               INITIAL='PCB number'                                     00034800
        DFHMDF POS=(15,27),LENGTH=06,ATTRB=(ASKIP,BRT),                X00034900
               INITIAL='within'                                         00035000
        DFHMDF POS=(15,34),LENGTH=13,ATTRB=(ASKIP,NORM),               X00035100
               INITIAL='the currently'                                  00035200
        DFHMDF POS=(15,48),LENGTH=09,ATTRB=(ASKIP,BRT),                X00035300
               INITIAL='scheduled'                                      00035400
        DFHMDF POS=(15,58),LENGTH=04,ATTRB=(ASKIP,NORM),               X00035500
               INITIAL='PSB.'                                           00035600
        DFHMDF POS=(16,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00035700
               INITIAL='DATABASE'                                       00035800
        DFHMDF POS=(16,10),LENGTH=05,ATTRB=(ASKIP,NORM),               X00035900
               INITIAL='.....'                                          00036000
        DFHMDF POS=(16,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00036100
               INITIAL='Displays the'                                   00036200
        DFHMDF POS=(16,29),LENGTH=04,ATTRB=(ASKIP,BRT),                X00036300
               INITIAL='name'                                           00036400
        DFHMDF POS=(16,34),LENGTH=06,ATTRB=(ASKIP,NORM),               X00036500
               INITIAL='of the'                                         00036600
        DFHMDF POS=(16,41),LENGTH=03,ATTRB=(ASKIP,BRT),                X00036700
               INITIAL='DBD'                                            00036800
        DFHMDF POS=(16,45),LENGTH=19,ATTRB=(ASKIP,NORM),               X00036900
               INITIAL='associated with the'                            00037000
        DFHMDF POS=(16,65),LENGTH=03,ATTRB=(ASKIP,BRT),                X00037100
               INITIAL='PCB'                                            00037200
        DFHMDF POS=(16,69),LENGTH=11,ATTRB=(ASKIP,NORM),               X00037300
               INITIAL='number at  '                                    00037400
        DFHMDF POS=(17,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00037500
               INITIAL='the'                                            00037600
        DFHMDF POS=(17,20),LENGTH=06,ATTRB=(ASKIP,BRT),                X00037700
               INITIAL='left. '                                         00037800
        DFHMDF POS=(17,27),LENGTH=04,ATTRB=(ASKIP,NORM),               X00037900
               INITIAL='This'                                           00038000
        DFHMDF POS=(17,32),LENGTH=03,ATTRB=(ASKIP,BRT),                X00038100
               INITIAL='DBD'                                            00038200
        DFHMDF POS=(17,36),LENGTH=21,ATTRB=(ASKIP,NORM),               X00038300
               INITIAL='name determines which'                          00038400
        DFHMDF POS=(17,58),LENGTH=08,ATTRB=(ASKIP,BRT),                X00038500
               INITIAL='database'                                       00038600
        DFHMDF POS=(17,67),LENGTH=07,ATTRB=(ASKIP,NORM),               X00038700
               INITIAL='will be'                                        00038800
        DFHMDF POS=(17,75),LENGTH=05,ATTRB=(ASKIP,BRT),                X00038900
               INITIAL='used '                                          00039000
        DFHMDF POS=(18,16),LENGTH=04,ATTRB=(ASKIP,NORM),               X00039100
               INITIAL='when'                                           00039200
        DFHMDF POS=(18,21),LENGTH=10,ATTRB=(ASKIP,BRT),                X00039300
               INITIAL='attempting'                                     00039400
        DFHMDF POS=(18,32),LENGTH=10,ATTRB=(ASKIP,NORM),               X00039500
               INITIAL='to satisfy'                                     00039600
        DFHMDF POS=(18,43),LENGTH=03,ATTRB=(ASKIP,BRT),                X00039700
               INITIAL='any'                                            00039800
        DFHMDF POS=(18,47),LENGTH=21,ATTRB=(ASKIP,NORM),               X00039900
               INITIAL='CALLs specifying this'                          00040000
        DFHMDF POS=(18,69),LENGTH=05,ATTRB=(ASKIP,BRT),                X00040100
               INITIAL='PCB. '                                          00040200
        DFHMDF POS=(18,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00040300
               INITIAL='It is'                                          00040400
        DFHMDF POS=(19,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00040500
               INITIAL='important'                                      00040600
        DFHMDF POS=(19,26),LENGTH=17,ATTRB=(ASKIP,NORM),               X00040700
               INITIAL='to note that this'                              00040800
        DFHMDF POS=(19,44),LENGTH=04,ATTRB=(ASKIP,BRT),                X00040900
               INITIAL='name'                                           00041000
        DFHMDF POS=(19,49),LENGTH=02,ATTRB=(ASKIP,NORM),               X00041100
               INITIAL='is'                                             00041200
        DFHMDF POS=(19,52),LENGTH=03,ATTRB=(ASKIP,BRT),                X00041300
               INITIAL='not'                                            00041400
        DFHMDF POS=(19,56),LENGTH=15,ATTRB=(ASKIP,NORM),               X00041500
               INITIAL='necessarily the'                                00041600
        DFHMDF POS=(19,72),LENGTH=04,ATTRB=(ASKIP,BRT),                X00041700
               INITIAL='same'                                           00041800
        DFHMDF POS=(19,77),LENGTH=03,ATTRB=(ASKIP,NORM),               X00041900
               INITIAL='as '                                            00042000
        DFHMDF POS=(20,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00042100
               INITIAL='the'                                            00042200
        DFHMDF POS=(20,20),LENGTH=04,ATTRB=(ASKIP,BRT),                X00042300
               INITIAL='"DD"'                                           00042400
        DFHMDF POS=(20,25),LENGTH=12,ATTRB=(ASKIP,NORM),               X00042500
               INITIAL='name for the'                                   00042600
        DFHMDF POS=(20,38),LENGTH=10,ATTRB=(ASKIP,BRT),                X00042700
               INITIAL='associated'                                     00042800
        DFHMDF POS=(20,49),LENGTH=09,ATTRB=(ASKIP,NORM),               X00042900
               INITIAL='database.'                                      00043000
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00043100
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00043200
               INITIAL='(continued)'                                    00043300
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00043400
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00043500
               INITIAL='PF:'                                            00043600
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00043700
               INITIAL='3/15'                                           00043800
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00043900
               INITIAL='Return'                                         00044000
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00044100
               INITIAL='    '                                           00044200
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00044300
               INITIAL='        '                                       00044400
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00044500
               INITIAL='8/20'                                           00044600
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00044700
               INITIAL='Forward'                                        00044800
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00044900
               INITIAL='ENTER:'                                         00045000
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00045100
               INITIAL='Forward'                                        00045200
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00045300
               INITIAL='CLEAR:'                                         00045400
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00045500
               INITIAL='Return'                                         00045600
*                                                                       00045700
        PRINT  ON,GEN                                                   00045800
        TITLE  'H E L P 2 0 1   -   H E L P   M A P   F O R   " P C B  X00045900
                S T A T U S   D I S P L A Y "   S C R E E N'            00046000
HELP201 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00046100
        PRINT  ON,NOGEN                                                 00046200
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00046300
               INITIAL='C L A R K E   D I V I S I O N   -  '            00046400
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00046500
               INITIAL='C O O P E R   I N D U S T R I E S'              00046600
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00046700
               INITIAL='DL/I DOS/VS "CALL"'                             00046800
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00046900
               INITIAL='ON-LINE'                                        00047000
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00047100
               INITIAL='TEST APPLICATION'                               00047200
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00047300
               INITIAL='(continued)'                                    00047400
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00047500
        DFHMDF POS=(05,01),LENGTH=04,ATTRB=(ASKIP,BRT),                X00047600
               INITIAL='OPT '                                           00047700
        DFHMDF POS=(05,06),LENGTH=09,ATTRB=(ASKIP,NORM),               X00047800
               INITIAL='.........'                                      00047900
        DFHMDF POS=(05,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00048000
               INITIAL='Displays the'                                   00048100
        DFHMDF POS=(05,29),LENGTH=18,ATTRB=(ASKIP,BRT),                X00048200
               INITIAL='processing options'                             00048300
        DFHMDF POS=(05,48),LENGTH=17,ATTRB=(ASKIP,NORM),               X00048400
               INITIAL='available for the'                              00048500
        DFHMDF POS=(05,66),LENGTH=05,ATTRB=(ASKIP,BRT),                X00048600
               INITIAL='first'                                          00048700
        DFHMDF POS=(05,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00048800
               INITIAL='sensi-  '                                       00048900
        DFHMDF POS=(06,16),LENGTH=19,ATTRB=(ASKIP,NORM),               X00049000
               INITIAL='tive segment in the'                            00049100
        DFHMDF POS=(06,36),LENGTH=03,ATTRB=(ASKIP,BRT),                X00049200
               INITIAL='PCB'                                            00049300
        DFHMDF POS=(06,40),LENGTH=14,ATTRB=(ASKIP,NORM),               X00049400
               INITIAL='that was being'                                 00049500
        DFHMDF POS=(06,55),LENGTH=07,ATTRB=(ASKIP,BRT),                X00049600
               INITIAL='checked'                                        00049700
        DFHMDF POS=(06,63),LENGTH=07,ATTRB=(ASKIP,NORM),               X00049800
               INITIAL='by this'                                        00049900
        DFHMDF POS=(06,71),LENGTH=09,ATTRB=(ASKIP,BRT),                X00050000
               INITIAL='screen.  '                                      00050100
        DFHMDF POS=(07,16),LENGTH=22,ATTRB=(ASKIP,NORM),               X00050200
               INITIAL='This processing option'                         00050300
        DFHMDF POS=(07,39),LENGTH=03,ATTRB=(ASKIP,BRT),                X00050400
               INITIAL='may'                                            00050500
        DFHMDF POS=(07,43),LENGTH=19,ATTRB=(ASKIP,NORM),               X00050600
               INITIAL='be the same for the'                            00050700
        DFHMDF POS=(07,63),LENGTH=06,ATTRB=(ASKIP,BRT),                X00050800
               INITIAL='entire'                                         00050900
        DFHMDF POS=(07,70),LENGTH=03,ATTRB=(ASKIP,NORM),               X00051000
               INITIAL='PCB'                                            00051100
        DFHMDF POS=(07,74),LENGTH=02,ATTRB=(ASKIP,BRT),                X00051200
               INITIAL='if'                                             00051300
        DFHMDF POS=(07,77),LENGTH=03,ATTRB=(ASKIP,NORM),               X00051400
               INITIAL='the'                                            00051500
        DFHMDF POS=(08,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00051600
               INITIAL='PCB was'                                        00051700
        DFHMDF POS=(08,24),LENGTH=05,ATTRB=(ASKIP,BRT),                X00051800
               INITIAL='gen''d'                                         00051900
        DFHMDF POS=(08,30),LENGTH=08,ATTRB=(ASKIP,NORM),               X00052000
               INITIAL='that way'                                       00052100
        DFHMDF POS=(08,39),LENGTH=02,ATTRB=(ASKIP,BRT),                X00052200
               INITIAL='or'                                             00052300
        DFHMDF POS=(08,42),LENGTH=06,ATTRB=(ASKIP,NORM),               X00052400
               INITIAL='it may'                                         00052500
        DFHMDF POS=(08,49),LENGTH=05,ATTRB=(ASKIP,BRT),                X00052600
               INITIAL='not. '                                          00052700
        DFHMDF POS=(08,55),LENGTH=03,ATTRB=(ASKIP,NORM),               X00052800
               INITIAL='The'                                            00052900
        DFHMDF POS=(08,59),LENGTH=16,ATTRB=(ASKIP,BRT),                X00053000
               INITIAL='Database Analyst'                               00053100
        DFHMDF POS=(08,76),LENGTH=04,ATTRB=(ASKIP,NORM),               X00053200
               INITIAL='(or '                                           00053300
        DFHMDF POS=(09,16),LENGTH=10,ATTRB=(ASKIP,BRT),                X00053400
               INITIAL='equivalent'                                     00053500
        DFHMDF POS=(09,27),LENGTH=10,ATTRB=(ASKIP,NORM),               X00053600
               INITIAL='person) at'                                     00053700
        DFHMDF POS=(09,38),LENGTH=04,ATTRB=(ASKIP,BRT),                X00053800
               INITIAL='your'                                           00053900
        DFHMDF POS=(09,43),LENGTH=12,ATTRB=(ASKIP,NORM),               X00054000
               INITIAL='installation'                                   00054100
        DFHMDF POS=(09,56),LENGTH=05,ATTRB=(ASKIP,BRT),                X00054200
               INITIAL='could'                                          00054300
        DFHMDF POS=(09,62),LENGTH=12,ATTRB=(ASKIP,NORM),               X00054400
               INITIAL='tell you for'                                   00054500
        DFHMDF POS=(09,75),LENGTH=05,ATTRB=(ASKIP,BRT),                X00054600
               INITIAL='sure.'                                          00054700
        DFHMDF POS=(10,01),LENGTH=04,ATTRB=(ASKIP,BRT),                X00054800
               INITIAL='DL/I'                                           00054900
        DFHMDF POS=(10,06),LENGTH=09,ATTRB=(ASKIP,NORM),               X00055000
               INITIAL='.........'                                      00055100
        DFHMDF POS=(10,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00055200
               INITIAL='Displays the'                                   00055300
        DFHMDF POS=(10,29),LENGTH=11,ATTRB=(ASKIP,BRT),                X00055400
               INITIAL='status code'                                    00055500
        DFHMDF POS=(10,41),LENGTH=11,ATTRB=(ASKIP,NORM),               X00055600
               INITIAL='returned by'                                    00055700
        DFHMDF POS=(10,53),LENGTH=11,ATTRB=(ASKIP,BRT),                X00055800
               INITIAL='DL/I DOS/VS'                                    00055900
        DFHMDF POS=(10,65),LENGTH=08,ATTRB=(ASKIP,NORM),               X00056000
               INITIAL='when the'                                       00056100
        DFHMDF POS=(10,74),LENGTH=06,ATTRB=(ASKIP,BRT),                X00056200
               INITIAL='status'                                         00056300
        DFHMDF POS=(11,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00056400
               INITIAL='of this'                                        00056500
        DFHMDF POS=(11,24),LENGTH=03,ATTRB=(ASKIP,BRT),                X00056600
               INITIAL='PCB'                                            00056700
        DFHMDF POS=(11,28),LENGTH=09,ATTRB=(ASKIP,NORM),               X00056800
               INITIAL='was being'                                      00056900
        DFHMDF POS=(11,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00057000
               INITIAL='checked'                                        00057100
        DFHMDF POS=(11,46),LENGTH=07,ATTRB=(ASKIP,NORM),               X00057200
               INITIAL='by this'                                        00057300
        DFHMDF POS=(11,54),LENGTH=08,ATTRB=(ASKIP,BRT),                X00057400
               INITIAL='screen. '                                       00057500
        DFHMDF POS=(11,63),LENGTH=13,ATTRB=(ASKIP,NORM),               X00057600
               INITIAL='The status is'                                  00057700
        DFHMDF POS=(11,77),LENGTH=03,ATTRB=(ASKIP,BRT),                X00057800
               INITIAL='ar-'                                            00057900
        DFHMDF POS=(12,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00058000
               INITIAL='bitrarily'                                      00058100
        DFHMDF POS=(12,26),LENGTH=13,ATTRB=(ASKIP,NORM),               X00058200
               INITIAL='determined by'                                  00058300
        DFHMDF POS=(12,40),LENGTH=07,ATTRB=(ASKIP,BRT),                X00058400
               INITIAL='issuing'                                        00058500
        DFHMDF POS=(12,48),LENGTH=08,ATTRB=(ASKIP,NORM),               X00058600
               INITIAL='a single'                                       00058700
        DFHMDF POS=(12,57),LENGTH=04,ATTRB=(ASKIP,BRT),                X00058800
               INITIAL='"GN"'                                           00058900
        DFHMDF POS=(12,62),LENGTH=04,ATTRB=(ASKIP,NORM),               X00059000
               INITIAL='CALL'                                           00059100
        DFHMDF POS=(12,67),LENGTH=07,ATTRB=(ASKIP,BRT),                X00059200
               INITIAL='against'                                        00059300
        DFHMDF POS=(12,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00059400
               INITIAL='this '                                          00059500
        DFHMDF POS=(13,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00059600
               INITIAL='PCB'                                            00059700
        DFHMDF POS=(13,20),LENGTH=07,ATTRB=(ASKIP,BRT),                X00059800
               INITIAL='without'                                        00059900
        DFHMDF POS=(13,28),LENGTH=10,ATTRB=(ASKIP,NORM),               X00060000
               INITIAL='specifying'                                     00060100
        DFHMDF POS=(13,39),LENGTH=03,ATTRB=(ASKIP,BRT),                X00060200
               INITIAL='any'                                            00060300
        DFHMDF POS=(13,43),LENGTH=29,ATTRB=(ASKIP,NORM),               X00060400
               INITIAL='Segment Search Arguments.  If'                  00060500
        DFHMDF POS=(13,73),LENGTH=07,ATTRB=(ASKIP,BRT),                X00060600
               INITIAL='SPACES '                                        00060700
        DFHMDF POS=(14,16),LENGTH=14,ATTRB=(ASKIP,NORM),               X00060800
               INITIAL='were returned'                                  00060900
        DFHMDF POS=(14,31),LENGTH=04,ATTRB=(ASKIP,BRT),                X00061000
               INITIAL='"OK"'                                           00061100
        DFHMDF POS=(14,36),LENGTH=13,ATTRB=(ASKIP,NORM),               X00061200
               INITIAL='is displayed.'                                  00061300
        DFHMDF POS=(15,01),LENGTH=07,ATTRB=(ASKIP,BRT),                X00061400
               INITIAL='CICS/VS'                                        00061500
        DFHMDF POS=(15,09),LENGTH=06,ATTRB=(ASKIP,NORM),               X00061600
               INITIAL='......'                                         00061700
        DFHMDF POS=(15,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00061800
               INITIAL='Displays the'                                   00061900
        DFHMDF POS=(15,29),LENGTH=20,ATTRB=(ASKIP,BRT),                X00062000
               INITIAL='User Interface Block'                           00062100
        DFHMDF POS=(15,50),LENGTH=15,ATTRB=(ASKIP,NORM),               X00062200
               INITIAL='return code (in'                                00062300
        DFHMDF POS=(15,66),LENGTH=14,ATTRB=(ASKIP,BRT),                X00062400
               INITIAL='hexidecimal   '                                 00062500
        DFHMDF POS=(16,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00062600
               INITIAL='format)'                                        00062700
        DFHMDF POS=(16,24),LENGTH=06,ATTRB=(ASKIP,BRT),                X00062800
               INITIAL='issued'                                         00062900
        DFHMDF POS=(16,31),LENGTH=02,ATTRB=(ASKIP,NORM),               X00063000
               INITIAL='by'                                             00063100
        DFHMDF POS=(16,34),LENGTH=07,ATTRB=(ASKIP,BRT),                X00063200
               INITIAL='CICS/VS'                                        00063300
        DFHMDF POS=(16,42),LENGTH=18,ATTRB=(ASKIP,NORM),               X00063400
               INITIAL='as a result of the'                             00063500
        DFHMDF POS=(16,61),LENGTH=06,ATTRB=(ASKIP,BRT),                X00063600
               INITIAL='status'                                         00063700
        DFHMDF POS=(16,68),LENGTH=12,ATTRB=(ASKIP,NORM),               X00063800
               INITIAL='checking    '                                   00063900
        DFHMDF POS=(17,16),LENGTH=04,ATTRB=(ASKIP,BRT),                X00064000
               INITIAL='CALL'                                           00064100
        DFHMDF POS=(17,21),LENGTH=21,ATTRB=(ASKIP,NORM),               X00064200
               INITIAL='described above.  The'                          00064300
        DFHMDF POS=(17,43),LENGTH=05,ATTRB=(ASKIP,BRT),                X00064400
               INITIAL='first'                                          00064500
        DFHMDF POS=(17,49),LENGTH=03,ATTRB=(ASKIP,NORM),               X00064600
               INITIAL='two'                                            00064700
        DFHMDF POS=(17,53),LENGTH=11,ATTRB=(ASKIP,BRT),                X00064800
               INITIAL='hexidecimal'                                    00064900
        DFHMDF POS=(17,65),LENGTH=15,ATTRB=(ASKIP,NORM),               X00065000
               INITIAL='digits were the'                                00065100
        DFHMDF POS=(18,16),LENGTH=05,ATTRB=(ASKIP,BRT),                X00065200
               INITIAL='value'                                          00065300
        DFHMDF POS=(18,22),LENGTH=08,ATTRB=(ASKIP,NORM),               X00065400
               INITIAL='found in'                                       00065500
        DFHMDF POS=(18,31),LENGTH=09,ATTRB=(ASKIP,BRT),                X00065600
               INITIAL='"UIBFCTR"'                                      00065700
        DFHMDF POS=(18,41),LENGTH=07,ATTRB=(ASKIP,NORM),               X00065800
               INITIAL='and the'                                        00065900
        DFHMDF POS=(18,49),LENGTH=06,ATTRB=(ASKIP,BRT),                X00066000
               INITIAL='second'                                         00066100
        DFHMDF POS=(18,56),LENGTH=03,ATTRB=(ASKIP,NORM),               X00066200
               INITIAL='two'                                            00066300
        DFHMDF POS=(18,60),LENGTH=11,ATTRB=(ASKIP,BRT),                X00066400
               INITIAL='hexidecimal'                                    00066500
        DFHMDF POS=(18,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00066600
               INITIAL='digits  '                                       00066700
        DFHMDF POS=(19,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00066800
               INITIAL='the'                                            00066900
        DFHMDF POS=(19,20),LENGTH=05,ATTRB=(ASKIP,BRT),                X00067000
               INITIAL='value'                                          00067100
        DFHMDF POS=(19,26),LENGTH=08,ATTRB=(ASKIP,NORM),               X00067200
               INITIAL='found in'                                       00067300
        DFHMDF POS=(19,35),LENGTH=11,ATTRB=(ASKIP,BRT),                X00067400
               INITIAL='"UIBDLTR". '                                    00067500
        DFHMDF POS=(19,47),LENGTH=07,ATTRB=(ASKIP,NORM),               X00067600
               INITIAL='See the'                                        00067700
        DFHMDF POS=(19,55),LENGTH=25,ATTRB=(ASKIP,BRT),                X00067800
               INITIAL='CICS/VS Application Pro- '                      00067900
        DFHMDF POS=(20,16),LENGTH=26,ATTRB=(ASKIP,BRT),                X00068000
               INITIAL='grammer''s Reference Manual'                    00068100
        DFHMDF POS=(20,43),LENGTH=15,ATTRB=(ASKIP,BRT),                X00068200
               INITIAL='(Command Level)'                                00068300
        DFHMDF POS=(20,59),LENGTH=10,ATTRB=(ASKIP,NORM),               X00068400
               INITIAL='for a more'                                     00068500
        DFHMDF POS=(20,70),LENGTH=08,ATTRB=(ASKIP,BRT),                X00068600
               INITIAL='detailed'                                       00068700
        DFHMDF POS=(21,16),LENGTH=14,ATTRB=(ASKIP,NORM),               X00068800
               INITIAL='description of'                                 00068900
        DFHMDF POS=(21,31),LENGTH=09,ATTRB=(ASKIP,NORM),               X00069000
               INITIAL='these two'                                      00069100
        DFHMDF POS=(21,41),LENGTH=06,ATTRB=(ASKIP,BRT),                X00069200
               INITIAL='fields'                                         00069300
        DFHMDF POS=(21,48),LENGTH=08,ATTRB=(ASKIP,NORM),               X00069400
               INITIAL='from the'                                       00069500
        DFHMDF POS=(21,57),LENGTH=04,ATTRB=(ASKIP,BRT),                X00069600
               INITIAL='UIB.'                                           00069700
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00069800
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00069900
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00070000
               INITIAL='PF:'                                            00070100
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00070200
               INITIAL='3/15'                                           00070300
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00070400
               INITIAL='Return'                                         00070500
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00070600
               INITIAL='7/19'                                           00070700
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00070800
               INITIAL='Backward'                                       00070900
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00071000
               INITIAL='    '                                           00071100
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00071200
               INITIAL='       '                                        00071300
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00071400
               INITIAL='ENTER:'                                         00071500
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00071600
               INITIAL='Return '                                        00071700
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00071800
               INITIAL='CLEAR:'                                         00071900
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00072000
               INITIAL='Return'                                         00072100
*                                                                       00072200
        PRINT  ON,GEN                                                   00072300
        TITLE  'H E L P 3 0 0   -   H E L P   M A P   F O R   " P A R MX00072400
                S   R E Q U E S T   S C R E E N "'                      00072500
HELP300 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00072600
        PRINT  ON,NOGEN                                                 00072700
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00072800
               INITIAL='C L A R K E   D I V I S I O N   -  '            00072900
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00073000
               INITIAL='C O O P E R   I N D U S T R I E S'              00073100
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00073200
               INITIAL='DL/I DOS/VS "CALL"'                             00073300
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00073400
               INITIAL='ON-LINE'                                        00073500
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00073600
               INITIAL='TEST APPLICATION'                               00073700
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00073800
        DFHMDF POS=(04,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00073900
               INITIAL='Screen: '                                       00074000
        DFHMDF POS=(04,10),LENGTH=22,ATTRB=(ASKIP,NORM),               X00074100
               INITIAL='PARMS REQUEST SCREEN  '                         00074200
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00074300
               INITIAL='Question: '                                     00074400
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00074500
               INITIAL='Will you please tell me a little more about thiX00074600
               s screen?            '                                   00074700
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00074800
        DFHMDF POS=(07,01),LENGTH=22,ATTRB=(ASKIP,NORM),               X00074900
               INITIAL='This screen is used to'                         00075000
        DFHMDF POS=(07,24),LENGTH=05,ATTRB=(ASKIP,BRT),                X00075100
               INITIAL='enter'                                          00075200
        DFHMDF POS=(07,30),LENGTH=36,ATTRB=(ASKIP,NORM),               X00075300
               INITIAL='all of the information to be used as'           00075400
        DFHMDF POS=(07,67),LENGTH=10,ATTRB=(ASKIP,BRT),                X00075500
               INITIAL='parameters'                                     00075600
        DFHMDF POS=(07,78),LENGTH=10,ATTRB=(ASKIP,NORM),               X00075700
               INITIAL='in a COBOL'                                     00075800
        DFHMDF POS=(08,09),LENGTH=06,ATTRB=(ASKIP,BRT),                X00075900
               INITIAL='"CALL"'                                         00076000
        DFHMDF POS=(08,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00076100
               INITIAL='statement to'                                   00076200
        DFHMDF POS=(08,29),LENGTH=13,ATTRB=(ASKIP,BRT),                X00076300
               INITIAL='DL/I DOS/VS. '                                  00076400
        DFHMDF POS=(08,43),LENGTH=03,ATTRB=(ASKIP,NORM),               X00076500
               INITIAL='The'                                            00076600
        DFHMDF POS=(08,47),LENGTH=06,ATTRB=(ASKIP,BRT),                X00076700
               INITIAL='format'                                         00076800
        DFHMDF POS=(08,54),LENGTH=14,ATTRB=(ASKIP,NORM),               X00076900
               INITIAL='of the CALL is'                                 00077000
        DFHMDF POS=(08,69),LENGTH=08,ATTRB=(ASKIP,BRT),                X00077100
               INITIAL='provided'                                       00077200
        DFHMDF POS=(08,78),LENGTH=13,ATTRB=(ASKIP,NORM),               X00077300
               INITIAL='as a familiar'                                  00077400
        DFHMDF POS=(09,12),LENGTH=09,ATTRB=(ASKIP,BRT),                X00077500
               INITIAL='reference'                                      00077600
        DFHMDF POS=(09,22),LENGTH=31,ATTRB=(ASKIP,NORM),               X00077700
               INITIAL='to assist you as you enter your'                00077800
        DFHMDF POS=(09,54),LENGTH=10,ATTRB=(ASKIP,BRT),                X00077900
               INITIAL='parameters'                                     00078000
        DFHMDF POS=(09,65),LENGTH=15,ATTRB=(ASKIP,NORM),               X00078100
               INITIAL='(Note: The     '                                00078200
        DFHMDF POS=(10,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00078300
               INITIAL='parenthesis'                                    00078400
        DFHMDF POS=(10,13),LENGTH=14,ATTRB=(ASKIP,NORM),               X00078500
               INITIAL='around "COUNT"'                                 00078600
        DFHMDF POS=(10,28),LENGTH=08,ATTRB=(ASKIP,BRT),                X00078700
               INITIAL='indicate'                                       00078800
        DFHMDF POS=(10,37),LENGTH=07,ATTRB=(ASKIP,NORM),               X00078900
               INITIAL='that an'                                        00079000
        DFHMDF POS=(10,45),LENGTH=05,ATTRB=(ASKIP,BRT),                X00079100
               INITIAL='entry'                                          00079200
        DFHMDF POS=(10,51),LENGTH=12,ATTRB=(ASKIP,NORM),               X00079300
               INITIAL='in the input'                                   00079400
        DFHMDF POS=(10,64),LENGTH=05,ATTRB=(ASKIP,BRT),                X00079500
               INITIAL='field'                                          00079600
        DFHMDF POS=(10,70),LENGTH=10,ATTRB=(ASKIP,NORM),               X00079700
               INITIAL='below is'                                       00079800
        DFHMDF POS=(11,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00079900
               INITIAL='optional'                                       00080000
        DFHMDF POS=(11,10),LENGTH=18,ATTRB=(ASKIP,NORM),               X00080100
               INITIAL=') to be executed. '                             00080200
        DFHMDF POS=(11,29),LENGTH=28,ATTRB=(ASKIP,NORM),               X00080300
               INITIAL='Following is a discussion of'                   00080400
        DFHMDF POS=(11,58),LENGTH=04,ATTRB=(ASKIP,BRT),                X00080500
               INITIAL='each'                                           00080600
        DFHMDF POS=(11,63),LENGTH=06,ATTRB=(ASKIP,NORM),               X00080700
               INITIAL='field:'                                         00080800
        DFHMDF POS=(12,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00080900
        DFHMDF POS=(13,01),LENGTH=04,ATTRB=(ASKIP,BRT),                X00081000
               INITIAL='PSB='                                           00081100
        DFHMDF POS=(13,06),LENGTH=09,ATTRB=(ASKIP,NORM),               X00081200
               INITIAL='.........'                                      00081300
        DFHMDF POS=(13,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00081400
               INITIAL='Displays the'                                   00081500
        DFHMDF POS=(13,29),LENGTH=04,ATTRB=(ASKIP,BRT),                X00081600
               INITIAL='name'                                           00081700
        DFHMDF POS=(13,34),LENGTH=26,ATTRB=(ASKIP,NORM),               X00081800
               INITIAL='of the currently scheduled'                     00081900
        DFHMDF POS=(13,61),LENGTH=03,ATTRB=(ASKIP,BRT),                X00082000
               INITIAL='PSB'                                            00082100
        DFHMDF POS=(13,65),LENGTH=05,ATTRB=(ASKIP,NORM),               X00082200
               INITIAL='and a'                                          00082300
        DFHMDF POS=(13,71),LENGTH=05,ATTRB=(ASKIP,BRT),                X00082400
               INITIAL='count'                                          00082500
        DFHMDF POS=(13,77),LENGTH=03,ATTRB=(ASKIP,NORM),               X00082600
               INITIAL='of '                                            00082700
        DFHMDF POS=(14,16),LENGTH=13,ATTRB=(ASKIP,NORM),               X00082800
               INITIAL='the number of'                                  00082900
        DFHMDF POS=(14,30),LENGTH=04,ATTRB=(ASKIP,BRT),                X00083000
               INITIAL='PCBs'                                           00083100
        DFHMDF POS=(14,35),LENGTH=07,ATTRB=(ASKIP,NORM),               X00083200
               INITIAL='in that'                                        00083300
        DFHMDF POS=(14,43),LENGTH=04,ATTRB=(ASKIP,BRT),                X00083400
               INITIAL='PSB.'                                           00083500
        DFHMDF POS=(15,01),LENGTH=07,ATTRB=(ASKIP,BRT),                X00083600
               INITIAL='(COUNT)'                                        00083700
        DFHMDF POS=(15,09),LENGTH=06,ATTRB=(ASKIP,NORM),               X00083800
               INITIAL='......'                                         00083900
        DFHMDF POS=(15,16),LENGTH=17,ATTRB=(ASKIP,NORM),               X00084000
               INITIAL='This field is for'                              00084100
        DFHMDF POS=(15,34),LENGTH=07,ATTRB=(ASKIP,BRT),                X00084200
               INITIAL='numeric'                                        00084300
        DFHMDF POS=(15,42),LENGTH=29,ATTRB=(ASKIP,NORM),               X00084400
               INITIAL='input, and corresponds to the'                  00084500
        DFHMDF POS=(15,72),LENGTH=08,ATTRB=(ASKIP,BRT),                X00084600
               INITIAL='''parm-  '                                      00084700
        DFHMDF POS=(16,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00084800
               INITIAL='count'''                                        00084900
        DFHMDF POS=(16,23),LENGTH=23,ATTRB=(ASKIP,NORM),               X00085000
               INITIAL='parameter in the normal'                        00085100
        DFHMDF POS=(16,47),LENGTH=04,ATTRB=(ASKIP,BRT),                X00085200
               INITIAL='DL/I'                                           00085300
        DFHMDF POS=(16,52),LENGTH=28,ATTRB=(ASKIP,NORM),               X00085400
               INITIAL='call format.  For this      '                   00085500
        DFHMDF POS=(17,16),LENGTH=08,ATTRB=(ASKIP,NORM),               X00085600
               INITIAL='program,'                                       00085700
        DFHMDF POS=(17,25),LENGTH=06,ATTRB=(ASKIP,BRT),                X00085800
               INITIAL='values'                                         00085900
        DFHMDF POS=(17,32),LENGTH=08,ATTRB=(ASKIP,NORM),               X00086000
               INITIAL='are from'                                       00086100
        DFHMDF POS=(17,41),LENGTH=01,ATTRB=(ASKIP,BRT),                X00086200
               INITIAL='3'                                              00086300
        DFHMDF POS=(17,43),LENGTH=02,ATTRB=(ASKIP,NORM),               X00086400
               INITIAL='to'                                             00086500
        DFHMDF POS=(17,46),LENGTH=03,ATTRB=(ASKIP,BRT),                X00086600
               INITIAL='8. '                                            00086700
        DFHMDF POS=(17,50),LENGTH=22,ATTRB=(ASKIP,NORM),               X00086800
               INITIAL='Entry of this count is'                         00086900
        DFHMDF POS=(17,73),LENGTH=07,ATTRB=(ASKIP,BRT),                X00087000
               INITIAL='only   '                                        00087100
        DFHMDF POS=(18,16),LENGTH=31,ATTRB=(ASKIP,NORM),               X00087200
               INITIAL='effective when you wish to have'                00087300
        DFHMDF POS=(18,48),LENGTH=05,ATTRB=(ASKIP,BRT),                X00087400
               INITIAL='fewer'                                          00087500
        DFHMDF POS=(18,54),LENGTH=26,ATTRB=(ASKIP,NORM),               X00087600
               INITIAL='parameters used in the    '                     00087700
        DFHMDF POS=(19,16),LENGTH=41,ATTRB=(ASKIP,NORM),               X00087800
               INITIAL='subsequent CALL than those on the screen,'      00087900
        DFHMDF POS=(19,58),LENGTH=07,ATTRB=(ASKIP,BRT),                X00088000
               INITIAL='without'                                        00088100
        DFHMDF POS=(19,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00088200
               INITIAL='having to     '                                 00088300
        DFHMDF POS=(20,16),LENGTH=05,ATTRB=(ASKIP,BRT),                X00088400
               INITIAL='erase'                                          00088500
        DFHMDF POS=(20,22),LENGTH=22,ATTRB=(ASKIP,NORM),               X00088600
               INITIAL='those same parameters.'                         00088700
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00088800
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00088900
               INITIAL='(continued)'                                    00089000
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00089100
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00089200
               INITIAL='PF:'                                            00089300
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00089400
               INITIAL='3/15'                                           00089500
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00089600
               INITIAL='Return'                                         00089700
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00089800
               INITIAL='    '                                           00089900
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00090000
               INITIAL='        '                                       00090100
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00090200
               INITIAL='8/20'                                           00090300
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00090400
               INITIAL='Forward'                                        00090500
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00090600
               INITIAL='ENTER:'                                         00090700
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00090800
               INITIAL='Forward'                                        00090900
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00091000
               INITIAL='CLEAR:'                                         00091100
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00091200
               INITIAL='Return'                                         00091300
*                                                                       00091400
        PRINT  ON,GEN                                                   00091500
        TITLE  'H E L P 3 0 1   -   H E L P   M A P   F O R   " P A R MX00091600
                S   R E Q U E S T   S C R E E N "'                      00091700
HELP301 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00091800
        PRINT  ON,NOGEN                                                 00091900
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00092000
               INITIAL='C L A R K E   D I V I S I O N   -  '            00092100
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00092200
               INITIAL='C O O P E R   I N D U S T R I E S'              00092300
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00092400
               INITIAL='DL/I DOS/VS "CALL"'                             00092500
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00092600
               INITIAL='ON-LINE'                                        00092700
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00092800
               INITIAL='TEST APPLICATION'                               00092900
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00093000
               INITIAL='(continued)'                                    00093100
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00093200
        DFHMDF POS=(05,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00093300
               INITIAL='FUNCTION'                                       00093400
        DFHMDF POS=(05,10),LENGTH=05,ATTRB=(ASKIP,NORM),               X00093500
               INITIAL='.....'                                          00093600
        DFHMDF POS=(05,16),LENGTH=17,ATTRB=(ASKIP,NORM),               X00093700
               INITIAL='This field is for'                              00093800
        DFHMDF POS=(05,34),LENGTH=09,ATTRB=(ASKIP,BRT),                X00093900
               INITIAL='character'                                      00094000
        DFHMDF POS=(05,44),LENGTH=36,ATTRB=(ASKIP,NORM),               X00094100
               INITIAL='input, and corresponds to the       '           00094200
        DFHMDF POS=(06,16),LENGTH=10,ATTRB=(ASKIP,BRT),                X00094300
               INITIAL='''function'''                                   00094400
        DFHMDF POS=(06,27),LENGTH=23,ATTRB=(ASKIP,NORM),               X00094500
               INITIAL='parameter in the normal'                        00094600
        DFHMDF POS=(06,51),LENGTH=04,ATTRB=(ASKIP,BRT),                X00094700
               INITIAL='DL/I'                                           00094800
        DFHMDF POS=(06,56),LENGTH=24,ATTRB=(ASKIP,NORM),               X00094900
               INITIAL='call format.  (Note: If '                       00095000
        DFHMDF POS=(07,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00095100
               INITIAL='any'                                            00095200
        DFHMDF POS=(07,20),LENGTH=10,ATTRB=(ASKIP,BRT),                X00095300
               INITIAL='"get hold"'                                     00095400
        DFHMDF POS=(07,31),LENGTH=23,ATTRB=(ASKIP,NORM),               X00095500
               INITIAL='functions are used, the'                        00095600
        DFHMDF POS=(07,55),LENGTH=16,ATTRB=(ASKIP,BRT),                X00095700
               INITIAL='SEGMENT I/O AREA'                               00095800
        DFHMDF POS=(07,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00095900
               INITIAL='on the  '                                       00096000
        DFHMDF POS=(08,16),LENGTH=22,ATTRB=(ASKIP,NORM),               X00096100
               INITIAL='Results Display Screen'                         00096200
        DFHMDF POS=(08,39),LENGTH=07,ATTRB=(ASKIP,NORM),               X00096300
               INITIAL='is made'                                        00096400
        DFHMDF POS=(08,47),LENGTH=09,ATTRB=(ASKIP,BRT),                X00096500
               INITIAL='available'                                      00096600
        DFHMDF POS=(08,57),LENGTH=03,ATTRB=(ASKIP,NORM),               X00096700
               INITIAL='for'                                            00096800
        DFHMDF POS=(08,61),LENGTH=06,ATTRB=(ASKIP,BRT),                X00096900
               INITIAL='input.'                                         00097000
        DFHMDF POS=(08,68),LENGTH=01,ATTRB=(ASKIP,NORM),               X00097100
               INITIAL=')'                                              00097200
        DFHMDF POS=(09,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00097300
               INITIAL='PCB'                                            00097400
        DFHMDF POS=(09,05),LENGTH=10,ATTRB=(ASKIP,NORM),               X00097500
               INITIAL='..........'                                     00097600
        DFHMDF POS=(09,16),LENGTH=17,ATTRB=(ASKIP,NORM),               X00097700
               INITIAL='This field is for'                              00097800
        DFHMDF POS=(09,34),LENGTH=07,ATTRB=(ASKIP,BRT),                X00097900
               INITIAL='numeric'                                        00098000
        DFHMDF POS=(09,42),LENGTH=29,ATTRB=(ASKIP,NORM),               X00098100
               INITIAL='input, and corresponds to the'                  00098200
        DFHMDF POS=(09,72),LENGTH=08,ATTRB=(ASKIP,BRT),                X00098300
               INITIAL='''db pcb'''                                     00098400
        DFHMDF POS=(10,16),LENGTH=23,ATTRB=(ASKIP,NORM),               X00098500
               INITIAL='parameter in the normal'                        00098600
        DFHMDF POS=(10,40),LENGTH=04,ATTRB=(ASKIP,BRT),                X00098700
               INITIAL='DL/I'                                           00098800
        DFHMDF POS=(10,45),LENGTH=24,ATTRB=(ASKIP,NORM),               X00098900
               INITIAL='call format.  This value'                       00099000
        DFHMDF POS=(10,70),LENGTH=04,ATTRB=(ASKIP,BRT),                X00099100
               INITIAL='must'                                           00099200
        DFHMDF POS=(10,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00099300
               INITIAL='be in'                                          00099400
        DFHMDF POS=(11,16),LENGTH=16,ATTRB=(ASKIP,NORM),               X00099500
               INITIAL='the range of the'                               00099600
        DFHMDF POS=(11,33),LENGTH=09,ATTRB=(ASKIP,BRT),                X00099700
               INITIAL='PCB count'                                      00099800
        DFHMDF POS=(11,43),LENGTH=20,ATTRB=(ASKIP,NORM),               X00099900
               INITIAL='displayed.  (Note: A'                           00100000
        DFHMDF POS=(11,64),LENGTH=04,ATTRB=(ASKIP,BRT),                X00100100
               INITIAL='zero'                                           00100200
        DFHMDF POS=(11,69),LENGTH=11,ATTRB=(ASKIP,NORM),               X00100300
               INITIAL='may be used'                                    00100400
        DFHMDF POS=(12,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00100500
               INITIAL='for PCB'                                        00100600
        DFHMDF POS=(12,24),LENGTH=09,ATTRB=(ASKIP,BRT),                X00100700
               INITIAL='selection'                                      00100800
        DFHMDF POS=(12,34),LENGTH=13,ATTRB=(ASKIP,NORM),               X00100900
               INITIAL='by a prompted'                                  00101000
        DFHMDF POS=(12,48),LENGTH=03,ATTRB=(ASKIP,BRT),                X00101100
               INITIAL='DBD'                                            00101200
        DFHMDF POS=(12,52),LENGTH=06,ATTRB=(ASKIP,NORM),               X00101300
               INITIAL='name.)'                                         00101400
        DFHMDF POS=(13,01),LENGTH=12,ATTRB=(ASKIP,BRT),                X00101500
               INITIAL='SEGMENT NAME'                                   00101600
        DFHMDF POS=(14,01),LENGTH=14,ATTRB=(ASKIP,BRT),                X00101700
               INITIAL='KEY FIELD NAME'                                 00101800
        DFHMDF POS=(15,01),LENGTH=19,ATTRB=(ASKIP,BRT),                X00101900
               INITIAL='RELATIONAL OPERATOR'                            00102000
        DFHMDF POS=(16,01),LENGTH=18,ATTRB=(ASKIP,BRT),                X00102100
               INITIAL='KEY FIELD CONTENTS'                             00102200
        DFHMDF POS=(16,20),LENGTH=03,ATTRB=(ASKIP,NORM),               X00102300
               INITIAL='...'                                            00102400
        DFHMDF POS=(16,24),LENGTH=05,ATTRB=(ASKIP,NORM),               X00102500
               INITIAL='These'                                          00102600
        DFHMDF POS=(16,30),LENGTH=04,ATTRB=(ASKIP,BRT),                X00102700
               INITIAL='four'                                           00102800
        DFHMDF POS=(16,35),LENGTH=14,ATTRB=(ASKIP,NORM),               X00102900
               INITIAL='fields are for'                                 00103000
        DFHMDF POS=(16,50),LENGTH=09,ATTRB=(ASKIP,BRT),                X00103100
               INITIAL='character'                                      00103200
        DFHMDF POS=(16,60),LENGTH=20,ATTRB=(ASKIP,NORM),               X00103300
               INITIAL='input, and are used '                           00103400
        DFHMDF POS=(17,16),LENGTH=11,ATTRB=(ASKIP,NORM),               X00103500
               INITIAL='to form the'                                    00103600
        DFHMDF POS=(17,28),LENGTH=15,ATTRB=(ASKIP,BRT),                X00103700
               INITIAL='''segment name'','                              00103800
        DFHMDF POS=(17,44),LENGTH=13,ATTRB=(ASKIP,BRT),                X00103900
               INITIAL='''field name'','                                00104000
        DFHMDF POS=(17,58),LENGTH=22,ATTRB=(ASKIP,BRT),                X00104100
               INITIAL='''relational operator'' '                       00104200
        DFHMDF POS=(18,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00104300
               INITIAL='and'                                            00104400
        DFHMDF POS=(18,20),LENGTH=19,ATTRB=(ASKIP,BRT),                X00104500
               INITIAL='''comparative value'''                          00104600
        DFHMDF POS=(18,40),LENGTH=26,ATTRB=(ASKIP,NORM),               X00104700
               INITIAL='portions (respectively) in'                     00104800
        DFHMDF POS=(18,67),LENGTH=03,ATTRB=(ASKIP,NORM),               X00104900
               INITIAL='the'                                            00105000
        DFHMDF POS=(18,71),LENGTH=03,ATTRB=(ASKIP,BRT),                X00105100
               INITIAL='SSA'                                            00105200
        DFHMDF POS=(19,16),LENGTH=31,ATTRB=(ASKIP,NORM),               X00105300
               INITIAL='format which corresponds to the'                00105400
        DFHMDF POS=(19,48),LENGTH=16,ATTRB=(ASKIP,BRT),                X00105500
               INITIAL='''ssa1 ... ssa15'''                             00105600
        DFHMDF POS=(19,65),LENGTH=15,ATTRB=(ASKIP,NORM),               X00105700
               INITIAL='parameters in '                                 00105800
        DFHMDF POS=(20,16),LENGTH=10,ATTRB=(ASKIP,NORM),               X00105900
               INITIAL='the normal'                                     00106000
        DFHMDF POS=(20,27),LENGTH=04,ATTRB=(ASKIP,BRT),                X00106100
               INITIAL='DL/I'                                           00106200
        DFHMDF POS=(20,32),LENGTH=19,ATTRB=(ASKIP,NORM),               X00106300
               INITIAL='call format.  Up to'                            00106400
        DFHMDF POS=(20,52),LENGTH=04,ATTRB=(ASKIP,BRT),                X00106500
               INITIAL='five'                                           00106600
        DFHMDF POS=(20,57),LENGTH=08,ATTRB=(ASKIP,NORM),               X00106700
               INITIAL='of these'                                       00106800
        DFHMDF POS=(20,66),LENGTH=06,ATTRB=(ASKIP,BRT),                X00106900
               INITIAL='''ssa''s'                                       00107000
        DFHMDF POS=(20,73),LENGTH=07,ATTRB=(ASKIP,NORM),               X00107100
               INITIAL='may be '                                        00107200
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00107300
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00107400
               INITIAL='(continued)'                                    00107500
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00107600
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00107700
               INITIAL='PF:'                                            00107800
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00107900
               INITIAL='3/15'                                           00108000
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00108100
               INITIAL='Return'                                         00108200
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00108300
               INITIAL='7/19'                                           00108400
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00108500
               INITIAL='Backward'                                       00108600
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00108700
               INITIAL='8/20'                                           00108800
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00108900
               INITIAL='Forward'                                        00109000
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00109100
               INITIAL='ENTER:'                                         00109200
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00109300
               INITIAL='Forward'                                        00109400
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00109500
               INITIAL='CLEAR:'                                         00109600
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00109700
               INITIAL='Return'                                         00109800
*                                                                       00109900
        PRINT  ON,GEN                                                   00110000
        TITLE  'H E L P 3 0 2   -   H E L P   M A P   F O R   " P A R MX00110100
                S   R E Q U E S T   S C R E E N "'                      00110200
HELP302 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00110300
        PRINT  ON,NOGEN                                                 00110400
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00110500
               INITIAL='C L A R K E   D I V I S I O N   -  '            00110600
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00110700
               INITIAL='C O O P E R   I N D U S T R I E S'              00110800
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00110900
               INITIAL='DL/I DOS/VS "CALL"'                             00111000
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00111100
               INITIAL='ON-LINE'                                        00111200
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00111300
               INITIAL='TEST APPLICATION'                               00111400
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00111500
               INITIAL='(continued)'                                    00111600
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00111700
        DFHMDF POS=(05,16),LENGTH=22,ATTRB=(ASKIP,NORM),               X00111800
               INITIAL='specified.  (Note:  An'                         00111900
        DFHMDF POS=(05,39),LENGTH=13,ATTRB=(ASKIP,BRT),                X00112000
               INITIAL='''unqualified'''                                00112100
        DFHMDF POS=(05,53),LENGTH=21,ATTRB=(ASKIP,NORM),               X00112200
               INITIAL='SSA is one having the'                          00112300
        DFHMDF POS=(05,75),LENGTH=05,ATTRB=(ASKIP,BRT),                X00112400
               INITIAL='''KEY '                                         00112500
        DFHMDF POS=(06,16),LENGTH=15,ATTRB=(ASKIP,BRT),                X00112600
               INITIAL='FIELD CONTENTS'''                               00112700
        DFHMDF POS=(06,32),LENGTH=09,ATTRB=(ASKIP,NORM),               X00112800
               INITIAL='omitted.)'                                      00112900
        DFHMDF POS=(07,01),LENGTH=22,ATTRB=(ASKIP,BRT),                X00113000
               INITIAL='Additional notes about'                         00113100
        DFHMDF POS=(08,01),LENGTH=18,ATTRB=(ASKIP,BRT),                X00113200
               INITIAL='KEY FIELD CONTENTS'                             00113300
        DFHMDF POS=(08,20),LENGTH=03,ATTRB=(ASKIP,NORM),               X00113400
               INITIAL='...'                                            00113500
        DFHMDF POS=(08,24),LENGTH=10,ATTRB=(ASKIP,NORM),               X00113600
               INITIAL='This field'                                     00113700
        DFHMDF POS=(08,35),LENGTH=03,ATTRB=(ASKIP,BRT),                X00113800
               INITIAL='may'                                            00113900
        DFHMDF POS=(08,39),LENGTH=09,ATTRB=(ASKIP,NORM),               X00114000
               INITIAL='have it''s'                                     00114100
        DFHMDF POS=(08,49),LENGTH=05,ATTRB=(ASKIP,BRT),                X00114200
               INITIAL='input'                                          00114300
        DFHMDF POS=(08,55),LENGTH=12,ATTRB=(ASKIP,NORM),               X00114400
               INITIAL='specified in'                                   00114500
        DFHMDF POS=(08,68),LENGTH=06,ATTRB=(ASKIP,BRT),                X00114600
               INITIAL='either'                                         00114700
        DFHMDF POS=(08,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00114800
               INITIAL='of   '                                          00114900
        DFHMDF POS=(09,16),LENGTH=03,ATTRB=(ASKIP,BRT),                X00115000
               INITIAL='two'                                            00115100
        DFHMDF POS=(09,20),LENGTH=08,ATTRB=(ASKIP,NORM),               X00115200
               INITIAL='formats,'                                       00115300
        DFHMDF POS=(09,29),LENGTH=09,ATTRB=(ASKIP,BRT),                X00115400
               INITIAL='character'                                      00115500
        DFHMDF POS=(09,39),LENGTH=02,ATTRB=(ASKIP,NORM),               X00115600
               INITIAL='or'                                             00115700
        DFHMDF POS=(09,42),LENGTH=13,ATTRB=(ASKIP,BRT),                X00115800
               INITIAL='hexidecimal. '                                  00115900
        DFHMDF POS=(09,56),LENGTH=05,ATTRB=(ASKIP,NORM),               X00116000
               INITIAL='Up to'                                          00116100
        DFHMDF POS=(09,62),LENGTH=03,ATTRB=(ASKIP,BRT),                X00116200
               INITIAL='120'                                            00116300
        DFHMDF POS=(09,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00116400
               INITIAL='EBCDIC char-  '                                 00116500
        DFHMDF POS=(10,16),LENGTH=23,ATTRB=(ASKIP,NORM),               X00116600
               INITIAL='acters (optionally, the'                        00116700
        DFHMDF POS=(10,40),LENGTH=10,ATTRB=(ASKIP,BRT),                X00116800
               INITIAL='FIELD MARK'                                     00116900
        DFHMDF POS=(10,51),LENGTH=03,ATTRB=(ASKIP,NORM),               X00117000
               INITIAL='key'                                            00117100
        DFHMDF POS=(10,55),LENGTH=03,ATTRB=(ASKIP,BRT),                X00117200
               INITIAL='may'                                            00117300
        DFHMDF POS=(10,59),LENGTH=10,ATTRB=(ASKIP,NORM),               X00117400
               INITIAL='be used to'                                     00117500
        DFHMDF POS=(10,70),LENGTH=10,ATTRB=(ASKIP,BRT),                X00117600
               INITIAL='specify   '                                     00117700
        DFHMDF POS=(11,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00117800
               INITIAL='the'                                            00117900
        DFHMDF POS=(11,20),LENGTH=08,ATTRB=(ASKIP,BRT),                X00118000
               INITIAL='location'                                       00118100
        DFHMDF POS=(11,29),LENGTH=09,ATTRB=(ASKIP,NORM),               X00118200
               INITIAL='for COBOL'                                      00118300
        DFHMDF POS=(11,39),LENGTH=09,ATTRB=(ASKIP,BRT),                X00118400
               INITIAL='LOW-VALUE'                                      00118500
        DFHMDF POS=(11,49),LENGTH=09,ATTRB=(ASKIP,NORM),               X00118600
               INITIAL='character'                                      00118700
        DFHMDF POS=(11,59),LENGTH=09,ATTRB=(ASKIP,BRT),                X00118800
               INITIAL='insertion'                                      00118900
        DFHMDF POS=(11,69),LENGTH=04,ATTRB=(ASKIP,NORM),               X00119000
               INITIAL='on a'                                           00119100
        DFHMDF POS=(11,74),LENGTH=06,ATTRB=(ASKIP,BRT),                X00119200
               INITIAL='one-  '                                         00119300
        DFHMDF POS=(12,16),LENGTH=07,ATTRB=(ASKIP,BRT),                X00119400
               INITIAL='for-one'                                        00119500
        DFHMDF POS=(12,24),LENGTH=06,ATTRB=(ASKIP,NORM),               X00119600
               INITIAL='basis)'                                         00119700
        DFHMDF POS=(12,31),LENGTH=03,ATTRB=(ASKIP,BRT),                X00119800
               INITIAL='may'                                            00119900
        DFHMDF POS=(12,35),LENGTH=19,ATTRB=(ASKIP,NORM),               X00120000
               INITIAL='be specified in the'                            00120100
        DFHMDF POS=(12,55),LENGTH=09,ATTRB=(ASKIP,BRT),                X00120200
               INITIAL='character'                                      00120300
        DFHMDF POS=(12,65),LENGTH=15,ATTRB=(ASKIP,NORM),               X00120400
               INITIAL='input format.  '                                00120500
        DFHMDF POS=(13,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00120600
               INITIAL='The'                                            00120700
        DFHMDF POS=(13,20),LENGTH=11,ATTRB=(ASKIP,BRT),                X00120800
               INITIAL='hexidecimal'                                    00120900
        DFHMDF POS=(13,32),LENGTH=06,ATTRB=(ASKIP,NORM),               X00121000
               INITIAL='format'                                         00121100
        DFHMDF POS=(13,39),LENGTH=04,ATTRB=(ASKIP,BRT),                X00121200
               INITIAL='must'                                           00121300
        DFHMDF POS=(13,44),LENGTH=14,ATTRB=(ASKIP,NORM),               X00121400
               INITIAL='begin with the'                                 00121500
        DFHMDF POS=(13,59),LENGTH=04,ATTRB=(ASKIP,BRT),                X00121600
               INITIAL='"X''"'                                          00121700
        DFHMDF POS=(13,64),LENGTH=16,ATTRB=(ASKIP,NORM),               X00121800
               INITIAL='two-character   '                               00121900
        DFHMDF POS=(14,16),LENGTH=08,ATTRB=(ASKIP,NORM),               X00122000
               INITIAL='sequence'                                       00122100
        DFHMDF POS=(14,25),LENGTH=03,ATTRB=(ASKIP,BRT),                X00122200
               INITIAL='and'                                            00122300
        DFHMDF POS=(14,29),LENGTH=12,ATTRB=(ASKIP,NORM),               X00122400
               INITIAL='end with the'                                   00122500
        DFHMDF POS=(14,42),LENGTH=03,ATTRB=(ASKIP,BRT),                X00122600
               INITIAL='"''"'                                           00122700
        DFHMDF POS=(14,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00122800
               INITIAL='single-character'                               00122900
        DFHMDF POS=(14,63),LENGTH=17,ATTRB=(ASKIP,BRT),                X00123000
               INITIAL='sequence.  Up to '                              00123100
        DFHMDF POS=(15,16),LENGTH=02,ATTRB=(ASKIP,BRT),                X00123200
               INITIAL='58'                                             00123300
        DFHMDF POS=(15,19),LENGTH=11,ATTRB=(ASKIP,NORM),               X00123400
               INITIAL='hexidecimal'                                    00123500
        DFHMDF POS=(15,31),LENGTH=05,ATTRB=(ASKIP,BRT),                X00123600
               INITIAL='pairs'                                          00123700
        DFHMDF POS=(15,37),LENGTH=03,ATTRB=(ASKIP,NORM),               X00123800
               INITIAL='(00'                                            00123900
        DFHMDF POS=(15,41),LENGTH=04,ATTRB=(ASKIP,BRT),                X00124000
               INITIAL='thru'                                           00124100
        DFHMDF POS=(15,46),LENGTH=03,ATTRB=(ASKIP,NORM),               X00124200
               INITIAL='FF)'                                            00124300
        DFHMDF POS=(15,50),LENGTH=03,ATTRB=(ASKIP,BRT),                X00124400
               INITIAL='may'                                            00124500
        DFHMDF POS=(15,54),LENGTH=12,ATTRB=(ASKIP,NORM),               X00124600
               INITIAL='be specified'                                   00124700
        DFHMDF POS=(15,67),LENGTH=07,ATTRB=(ASKIP,BRT),                X00124800
               INITIAL='between'                                        00124900
        DFHMDF POS=(15,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00125000
               INITIAL='the  '                                          00125100
        DFHMDF POS=(16,16),LENGTH=09,ATTRB=(ASKIP,NORM),               X00125200
               INITIAL='beginning'                                      00125300
        DFHMDF POS=(16,26),LENGTH=03,ATTRB=(ASKIP,BRT),                X00125400
               INITIAL='and'                                            00125500
        DFHMDF POS=(16,30),LENGTH=06,ATTRB=(ASKIP,NORM),               X00125600
               INITIAL='ending'                                         00125700
        DFHMDF POS=(16,37),LENGTH=11,ATTRB=(ASKIP,BRT),                X00125800
               INITIAL='hexidecimal'                                    00125900
        DFHMDF POS=(16,49),LENGTH=12,ATTRB=(ASKIP,NORM),               X00126000
               INITIAL='input format'                                   00126100
        DFHMDF POS=(16,62),LENGTH=11,ATTRB=(ASKIP,BRT),                X00126200
               INITIAL='designation'                                    00126300
        DFHMDF POS=(16,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00126400
               INITIAL='char- '                                         00126500
        DFHMDF POS=(17,16),LENGTH=05,ATTRB=(ASKIP,NORM),               X00126600
               INITIAL='acter'                                          00126700
        DFHMDF POS=(17,22),LENGTH=09,ATTRB=(ASKIP,BRT),                X00126800
               INITIAL='sequences'                                      00126900
        DFHMDF POS=(17,32),LENGTH=05,ATTRB=(ASKIP,NORM),               X00127000
               INITIAL='(this'                                          00127100
        DFHMDF POS=(17,38),LENGTH=05,ATTRB=(ASKIP,BRT),                X00127200
               INITIAL='means'                                          00127300
        DFHMDF POS=(17,44),LENGTH=08,ATTRB=(ASKIP,NORM),               X00127400
               INITIAL='that the'                                       00127500
        DFHMDF POS=(17,53),LENGTH=10,ATTRB=(ASKIP,BRT),                X00127600
               INITIAL='key length'                                     00127700
        DFHMDF POS=(17,64),LENGTH=16,ATTRB=(ASKIP,NORM),               X00127800
               INITIAL='for that        '                               00127900
        DFHMDF POS=(18,16),LENGTH=10,ATTRB=(ASKIP,NORM),               X00128000
               INITIAL='particular'                                     00128100
        DFHMDF POS=(18,27),LENGTH=07,ATTRB=(ASKIP,BRT),                X00128200
               INITIAL='segment'                                        00128300
        DFHMDF POS=(18,35),LENGTH=10,ATTRB=(ASKIP,NORM),               X00128400
               INITIAL='can not be'                                     00128500
        DFHMDF POS=(18,46),LENGTH=07,ATTRB=(ASKIP,BRT),                X00128600
               INITIAL='greater'                                        00128700
        DFHMDF POS=(18,54),LENGTH=04,ATTRB=(ASKIP,NORM),               X00128800
               INITIAL='than'                                           00128900
        DFHMDF POS=(18,59),LENGTH=02,ATTRB=(ASKIP,BRT),                X00129000
               INITIAL='58'                                             00129100
        DFHMDF POS=(18,62),LENGTH=02,ATTRB=(ASKIP,NORM),               X00129200
               INITIAL=').'                                             00129300
        DFHMDF POS=(19,16),LENGTH=18,ATTRB=(ASKIP,NORM),               X00129400
               INITIAL='Also, whenever the'                             00129500
        DFHMDF POS=(19,35),LENGTH=06,ATTRB=(ASKIP,BRT),                X00129600
               INITIAL='length'                                         00129700
        DFHMDF POS=(19,42),LENGTH=11,ATTRB=(ASKIP,NORM),               X00129800
               INITIAL='of the data'                                    00129900
        DFHMDF POS=(19,54),LENGTH=07,ATTRB=(ASKIP,BRT),                X00130000
               INITIAL='entered'                                        00130100
        DFHMDF POS=(19,62),LENGTH=18,ATTRB=(ASKIP,NORM),               X00130200
               INITIAL='in this field     '                             00130300
        DFHMDF POS=(20,16),LENGTH=08,ATTRB=(ASKIP,BRT),                X00130400
               INITIAL='changes,'                                       00130500
        DFHMDF POS=(20,25),LENGTH=03,ATTRB=(ASKIP,NORM),               X00130600
               INITIAL='the'                                            00130700
        DFHMDF POS=(20,29),LENGTH=09,ATTRB=(ASKIP,BRT),                X00130800
               INITIAL='ERASE EOF'                                      00130900
        DFHMDF POS=(20,39),LENGTH=21,ATTRB=(ASKIP,NORM),               X00131000
               INITIAL='key should be used to'                          00131100
        DFHMDF POS=(20,61),LENGTH=06,ATTRB=(ASKIP,BRT),                X00131200
               INITIAL='insure'                                         00131300
        DFHMDF POS=(20,68),LENGTH=12,ATTRB=(ASKIP,NORM),               X00131400
               INITIAL='that the    '                                   00131500
        DFHMDF POS=(21,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00131600
               INITIAL='program'                                        00131700
        DFHMDF POS=(21,24),LENGTH=04,ATTRB=(ASKIP,BRT),                X00131800
               INITIAL='will'                                           00131900
        DFHMDF POS=(21,29),LENGTH=07,ATTRB=(ASKIP,NORM),               X00132000
               INITIAL='get the'                                        00132100
        DFHMDF POS=(21,37),LENGTH=07,ATTRB=(ASKIP,BRT),                X00132200
               INITIAL='correct'                                        00132300
        DFHMDF POS=(21,45),LENGTH=08,ATTRB=(ASKIP,NORM),               X00132400
               INITIAL='length. '                                       00132500
        DFHMDF POS=(21,54),LENGTH=05,ATTRB=(ASKIP,BRT),                X00132600
               INITIAL='After'                                          00132700
        DFHMDF POS=(21,60),LENGTH=12,ATTRB=(ASKIP,NORM),               X00132800
               INITIAL='that this is'                                   00132900
        DFHMDF POS=(21,73),LENGTH=07,ATTRB=(ASKIP,BRT),                X00133000
               INITIAL='not    '                                        00133100
        DFHMDF POS=(22,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00133200
               INITIAL='necessary'                                      00133300
        DFHMDF POS=(22,26),LENGTH=06,ATTRB=(ASKIP,NORM),               X00133400
               INITIAL='as the'                                         00133500
        DFHMDF POS=(22,33),LENGTH=07,ATTRB=(ASKIP,BRT),                X00133600
               INITIAL='program'                                        00133700
        DFHMDF POS=(22,41),LENGTH=04,ATTRB=(ASKIP,NORM),               X00133800
               INITIAL='will'                                           00133900
        DFHMDF POS=(22,46),LENGTH=08,ATTRB=(ASKIP,BRT),                X00134000
               INITIAL='remember'                                       00134100
        DFHMDF POS=(22,55),LENGTH=12,ATTRB=(ASKIP,NORM),               X00134200
               INITIAL='this length.'                                   00134300
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00134400
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00134500
               INITIAL='PF:'                                            00134600
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00134700
               INITIAL='3/15'                                           00134800
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00134900
               INITIAL='Return'                                         00135000
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00135100
               INITIAL='7/19'                                           00135200
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00135300
               INITIAL='Backward'                                       00135400
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00135500
               INITIAL='    '                                           00135600
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00135700
               INITIAL='       '                                        00135800
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00135900
               INITIAL='ENTER:'                                         00136000
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00136100
               INITIAL='Return '                                        00136200
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00136300
               INITIAL='CLEAR:'                                         00136400
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00136500
               INITIAL='Return'                                         00136600
*                                                                       00136700
        PRINT  ON,GEN                                                   00136800
        TITLE  'E R O R 3 0 3   -   E R R O R   M A P   F O R   " ( C OX00136900
                U N T ) "   F I E L D'                                  00137000
EROR303 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00137100
        PRINT  ON,NOGEN                                                 00137200
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00137300
               INITIAL='C L A R K E   D I V I S I O N   -  '            00137400
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00137500
               INITIAL='C O O P E R   I N D U S T R I E S'              00137600
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00137700
               INITIAL='DL/I DOS/VS "CALL"'                             00137800
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00137900
               INITIAL='ON-LINE'                                        00138000
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00138100
               INITIAL='TEST APPLICATION'                               00138200
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00138300
        DFHMDF POS=(04,01),LENGTH=07,ATTRB=(ASKIP,BRT),                X00138400
               INITIAL='Field: '                                        00138500
        DFHMDF POS=(04,10),LENGTH=09,ATTRB=(ASKIP,NORM),               X00138600
               INITIAL='"(COUNT)"'                                      00138700
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00138800
               INITIAL='Question: '                                     00138900
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00139000
               INITIAL='Will you please tell me what is wrong with thisX00139100
                entry?              '                                   00139200
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00139300
        DFHMDF POS=(07,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00139400
        DFHMDF POS=(08,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00139500
               INITIAL='. the value you entered is'                     00139600
        DFHMDF POS=(08,36),LENGTH=03,ATTRB=(ASKIP,BRT),                X00139700
               INITIAL='not'                                            00139800
        DFHMDF POS=(08,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00139900
               INITIAL='numeric'                                        00140000
        DFHMDF POS=(09,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00140100
        DFHMDF POS=(10,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00140200
               INITIAL='. the value you entered is'                     00140300
        DFHMDF POS=(10,36),LENGTH=04,ATTRB=(ASKIP,BRT),                X00140400
               INITIAL='less'                                           00140500
        DFHMDF POS=(10,41),LENGTH=06,ATTRB=(ASKIP,NORM),               X00140600
               INITIAL='than 3'                                         00140700
        DFHMDF POS=(11,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00140800
        DFHMDF POS=(12,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00140900
               INITIAL='. the value you entered is'                     00141000
        DFHMDF POS=(12,36),LENGTH=07,ATTRB=(ASKIP,BRT),                X00141100
               INITIAL='greater'                                        00141200
        DFHMDF POS=(12,44),LENGTH=06,ATTRB=(ASKIP,NORM),               X00141300
               INITIAL='than 8'                                         00141400
        DFHMDF POS=(13,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00141500
        DFHMDF POS=(14,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00141600
               INITIAL='. the value you entered is'                     00141700
        DFHMDF POS=(14,36),LENGTH=07,ATTRB=(ASKIP,BRT),                X00141800
               INITIAL='greater'                                        00141900
        DFHMDF POS=(14,44),LENGTH=29,ATTRB=(ASKIP,NORM),               X00142000
               INITIAL='than the number of parameters'                  00142100
        DFHMDF POS=(15,11),LENGTH=16,ATTRB=(ASKIP,NORM),               X00142200
               INITIAL='determined to be'                               00142300
        DFHMDF POS=(15,28),LENGTH=07,ATTRB=(ASKIP,BRT),                X00142400
               INITIAL='present'                                        00142500
        DFHMDF POS=(15,36),LENGTH=14,ATTRB=(ASKIP,NORM),               X00142600
               INITIAL='by the program'                                 00142700
        DFHMDF POS=(16,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00142800
        DFHMDF POS=(17,01),LENGTH=06,ATTRB=(ASKIP,BRT),                X00142900
               INITIAL='NOTE: '                                         00143000
        DFHMDF POS=(17,08),LENGTH=34,ATTRB=(ASKIP,NORM),               X00143100
               INITIAL='The ''parmcount'' used in DL/I calls'           00143200
        DFHMDF POS=(17,43),LENGTH=10,ATTRB=(ASKIP,BRT),                X00143300
               INITIAL='designates'                                     00143400
        DFHMDF POS=(17,54),LENGTH=24,ATTRB=(ASKIP,NORM),               X00143500
               INITIAL='the number of parameters'                       00143600
        DFHMDF POS=(18,08),LENGTH=04,ATTRB=(ASKIP,NORM),               X00143700
               INITIAL='that'                                           00143800
        DFHMDF POS=(18,13),LENGTH=06,ATTRB=(ASKIP,BRT),                X00143900
               INITIAL='follow'                                         00144000
        DFHMDF POS=(18,20),LENGTH=33,ATTRB=(ASKIP,NORM),               X00144100
               INITIAL='the parmcount itself.  Therefore,'              00144200
        DFHMDF POS=(18,54),LENGTH=04,ATTRB=(ASKIP,BRT),                X00144300
               INITIAL='each'                                           00144400
        DFHMDF POS=(18,59),LENGTH=21,ATTRB=(ASKIP,NORM),               X00144500
               INITIAL='of the fields used in'                          00144600
        DFHMDF POS=(19,08),LENGTH=04,ATTRB=(ASKIP,BRT),                X00144700
               INITIAL='this'                                           00144800
        DFHMDF POS=(19,13),LENGTH=09,ATTRB=(ASKIP,NORM),               X00144900
               INITIAL='call have'                                      00145000
        DFHMDF POS=(19,23),LENGTH=05,ATTRB=(ASKIP,BRT),                X00145100
               INITIAL='these'                                          00145200
        DFHMDF POS=(19,29),LENGTH=22,ATTRB=(ASKIP,NORM),               X00145300
               INITIAL='parmcounts associated:'                         00145400
        DFHMDF POS=(19,52),LENGTH=01,ATTRB=(ASKIP,BRT),                X00145500
               INITIAL='1'                                              00145600
        DFHMDF POS=(19,54),LENGTH=14,ATTRB=(ASKIP,NORM),               X00145700
               INITIAL='is "FUNCTION",'                                 00145800
        DFHMDF POS=(19,69),LENGTH=01,ATTRB=(ASKIP,BRT),                X00145900
               INITIAL='2'                                              00146000
        DFHMDF POS=(19,71),LENGTH=09,ATTRB=(ASKIP,NORM),               X00146100
               INITIAL='is "PCB",'                                      00146200
        DFHMDF POS=(20,08),LENGTH=01,ATTRB=(ASKIP,BRT),                X00146300
               INITIAL='3'                                              00146400
        DFHMDF POS=(20,10),LENGTH=22,ATTRB=(ASKIP,NORM),               X00146500
               INITIAL='is "SEGMENT I/O AREA",'                         00146600
        DFHMDF POS=(20,33),LENGTH=01,ATTRB=(ASKIP,BRT),                X00146700
               INITIAL='4'                                              00146800
        DFHMDF POS=(20,35),LENGTH=08,ATTRB=(ASKIP,NORM),               X00146900
               INITIAL='is ssa1,'                                       00147000
        DFHMDF POS=(20,44),LENGTH=01,ATTRB=(ASKIP,BRT),                X00147100
               INITIAL='5'                                              00147200
        DFHMDF POS=(20,46),LENGTH=08,ATTRB=(ASKIP,NORM),               X00147300
               INITIAL='is ssa2,'                                       00147400
        DFHMDF POS=(20,55),LENGTH=01,ATTRB=(ASKIP,BRT),                X00147500
               INITIAL='6'                                              00147600
        DFHMDF POS=(20,57),LENGTH=08,ATTRB=(ASKIP,NORM),               X00147700
               INITIAL='is ssa3,'                                       00147800
        DFHMDF POS=(20,66),LENGTH=01,ATTRB=(ASKIP,BRT),                X00147900
               INITIAL='7'                                              00148000
        DFHMDF POS=(20,68),LENGTH=12,ATTRB=(ASKIP,NORM),               X00148100
               INITIAL='is ssa4, and'                                   00148200
        DFHMDF POS=(21,08),LENGTH=01,ATTRB=(ASKIP,BRT),                X00148300
               INITIAL='8'                                              00148400
        DFHMDF POS=(21,10),LENGTH=08,ATTRB=(ASKIP,NORM),               X00148500
               INITIAL='is ssa5.'                                       00148600
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00148700
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00148800
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00148900
               INITIAL='PF:'                                            00149000
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00149100
               INITIAL='3/15'                                           00149200
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00149300
               INITIAL='Return'                                         00149400
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00149500
               INITIAL='    '                                           00149600
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00149700
               INITIAL='        '                                       00149800
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00149900
               INITIAL='    '                                           00150000
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00150100
               INITIAL='       '                                        00150200
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00150300
               INITIAL='ENTER:'                                         00150400
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00150500
               INITIAL='Return '                                        00150600
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00150700
               INITIAL='CLEAR:'                                         00150800
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00150900
               INITIAL='Return'                                         00151000
*                                                                       00151100
        PRINT  ON,GEN                                                   00151200
        TITLE  'E R O R 3 0 4   -   E R R O R   M A P   F O R   " P C BX00151300
                "   &&   " D B D N A M E ? "   F I E L D S'             00151400
EROR304 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00151500
        PRINT  ON,NOGEN                                                 00151600
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00151700
               INITIAL='C L A R K E   D I V I S I O N   -  '            00151800
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00151900
               INITIAL='C O O P E R   I N D U S T R I E S'              00152000
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00152100
               INITIAL='DL/I DOS/VS "CALL"'                             00152200
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00152300
               INITIAL='ON-LINE'                                        00152400
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00152500
               INITIAL='TEST APPLICATION'                               00152600
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00152700
        DFHMDF POS=(04,01),LENGTH=07,ATTRB=(ASKIP,BRT),                X00152800
               INITIAL='Field: '                                        00152900
        DFHMDF POS=(04,10),LENGTH=35,ATTRB=(ASKIP,NORM),               X00153000
               INITIAL='"PCB"  (or prompted DBD name field)'            00153100
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00153200
               INITIAL='Question: '                                     00153300
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00153400
               INITIAL='Will you please tell me what is wrong with thisX00153500
                entry?              '                                   00153600
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00153700
        DFHMDF POS=(07,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00153800
        DFHMDF POS=(08,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00153900
               INITIAL='. the value you entered is'                     00154000
        DFHMDF POS=(08,36),LENGTH=03,ATTRB=(ASKIP,BRT),                X00154100
               INITIAL='not'                                            00154200
        DFHMDF POS=(08,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00154300
               INITIAL='numeric'                                        00154400
        DFHMDF POS=(09,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00154500
        DFHMDF POS=(10,09),LENGTH=37,ATTRB=(ASKIP,NORM),               X00154600
               INITIAL='. the PCB number you entered is for a'          00154700
        DFHMDF POS=(10,47),LENGTH=14,ATTRB=(ASKIP,BRT),                X00154800
               INITIAL='non-authorized'                                 00154900
        DFHMDF POS=(10,62),LENGTH=03,ATTRB=(ASKIP,NORM),               X00155000
               INITIAL='DBD'                                            00155100
        DFHMDF POS=(11,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00155200
        DFHMDF POS=(12,09),LENGTH=22,ATTRB=(ASKIP,NORM),               X00155300
               INITIAL='. the PCB number was a'                         00155400
        DFHMDF POS=(12,32),LENGTH=04,ATTRB=(ASKIP,BRT),                X00155500
               INITIAL='zero'                                           00155600
        DFHMDF POS=(12,37),LENGTH=18,ATTRB=(ASKIP,NORM),               X00155700
               INITIAL='and a DBD name was'                             00155800
        DFHMDF POS=(12,56),LENGTH=03,ATTRB=(ASKIP,BRT),                X00155900
               INITIAL='not'                                            00156000
        DFHMDF POS=(12,60),LENGTH=07,ATTRB=(ASKIP,NORM),               X00156100
               INITIAL='entered'                                        00156200
        DFHMDF POS=(13,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00156300
        DFHMDF POS=(14,09),LENGTH=35,ATTRB=(ASKIP,NORM),               X00156400
               INITIAL='. the DBD name you entered is for a'            00156500
        DFHMDF POS=(14,45),LENGTH=14,ATTRB=(ASKIP,BRT),                X00156600
               INITIAL='non-authorized'                                 00156700
        DFHMDF POS=(14,60),LENGTH=03,ATTRB=(ASKIP,NORM),               X00156800
               INITIAL='DBD'                                            00156900
        DFHMDF POS=(15,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00157000
        DFHMDF POS=(16,09),LENGTH=30,ATTRB=(ASKIP,NORM),               X00157100
               INITIAL='. the DBD name you entered was'                 00157200
        DFHMDF POS=(16,40),LENGTH=03,ATTRB=(ASKIP,BRT),                X00157300
               INITIAL='not'                                            00157400
        DFHMDF POS=(16,44),LENGTH=12,ATTRB=(ASKIP,NORM),               X00157500
               INITIAL='found in the'                                   00157600
        DFHMDF POS=(16,57),LENGTH=09,ATTRB=(ASKIP,BRT),                X00157700
               INITIAL='scheduled'                                      00157800
        DFHMDF POS=(16,67),LENGTH=03,ATTRB=(ASKIP,NORM),               X00157900
               INITIAL='PSB'                                            00158000
        DFHMDF POS=(17,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00158100
        DFHMDF POS=(18,09),LENGTH=26,ATTRB=(ASKIP,NORM),               X00158200
               INITIAL='. the value you entered is'                     00158300
        DFHMDF POS=(18,36),LENGTH=07,ATTRB=(ASKIP,BRT),                X00158400
               INITIAL='greater'                                        00158500
        DFHMDF POS=(18,44),LENGTH=23,ATTRB=(ASKIP,NORM),               X00158600
               INITIAL='than the number of PCBs'                        00158700
        DFHMDF POS=(19,11),LENGTH=06,ATTRB=(ASKIP,NORM),               X00158800
               INITIAL='in the'                                         00158900
        DFHMDF POS=(19,18),LENGTH=09,ATTRB=(ASKIP,BRT),                X00159000
               INITIAL='scheduled'                                      00159100
        DFHMDF POS=(19,28),LENGTH=23,ATTRB=(ASKIP,NORM),               X00159200
               INITIAL='PSB or than the program'                        00159300
        DFHMDF POS=(19,52),LENGTH=07,ATTRB=(ASKIP,BRT),                X00159400
               INITIAL='allowed'                                        00159500
        DFHMDF POS=(19,60),LENGTH=04,ATTRB=(ASKIP,NORM),               X00159600
               INITIAL='for.'                                           00159700
        DFHMDF POS=(20,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00159800
        DFHMDF POS=(21,01),LENGTH=06,ATTRB=(ASKIP,BRT),                X00159900
               INITIAL='NOTE: '                                         00160000
        DFHMDF POS=(21,08),LENGTH=25,ATTRB=(ASKIP,NORM),               X00160100
               INITIAL='This program allows for a'                      00160200
        DFHMDF POS=(21,34),LENGTH=07,ATTRB=(ASKIP,BRT),                X00160300
               INITIAL='maximum'                                        00160400
        DFHMDF POS=(21,42),LENGTH=10,ATTRB=(ASKIP,NORM),               X00160500
               INITIAL='of 32 PCBs'                                     00160600
        DFHMDF POS=(21,53),LENGTH=03,ATTRB=(ASKIP,BRT),                X00160700
               INITIAL='per'                                            00160800
        DFHMDF POS=(21,57),LENGTH=14,ATTRB=(ASKIP,NORM),               X00160900
               INITIAL='scheduled PSB.'                                 00161000
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00161100
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00161200
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00161300
               INITIAL='PF:'                                            00161400
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00161500
               INITIAL='3/15'                                           00161600
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00161700
               INITIAL='Return'                                         00161800
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00161900
               INITIAL='    '                                           00162000
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00162100
               INITIAL='        '                                       00162200
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00162300
               INITIAL='    '                                           00162400
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00162500
               INITIAL='       '                                        00162600
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00162700
               INITIAL='ENTER:'                                         00162800
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00162900
               INITIAL='Return '                                        00163000
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00163100
               INITIAL='CLEAR:'                                         00163200
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00163300
               INITIAL='Return'                                         00163400
*                                                                       00163500
        PRINT  ON,GEN                                                   00163600
        TITLE  'E R O R 3 0 5   -   E R R O R   M A P   F O R   " K E YX00163700
                  F I E L D   C O N T E N T S "   F I E L D'            00163800
EROR305 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00163900
        PRINT  ON,NOGEN                                                 00164000
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00164100
               INITIAL='C L A R K E   D I V I S I O N   -  '            00164200
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00164300
               INITIAL='C O O P E R   I N D U S T R I E S'              00164400
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00164500
               INITIAL='DL/I DOS/VS "CALL"'                             00164600
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00164700
               INITIAL='ON-LINE'                                        00164800
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00164900
               INITIAL='TEST APPLICATION'                               00165000
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00165100
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00165200
        DFHMDF POS=(05,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00165300
        DFHMDF POS=(06,26),LENGTH=23,ATTRB=(ASKIP,NORM),               X00165400
               INITIAL='* * *   W A R N I N G   * * *'                  00165500
        DFHMDF POS=(07,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00165600
        DFHMDF POS=(08,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00165700
               INITIAL='     The hex key content you attempted to speciX00165800
               fy for one of the fields labeled'                        00165900
        DFHMDF POS=(09,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00166000
               INITIAL='''KEY FIELD CONTENTS'', was determined to have X00166100
               invalid hexidecimal digits used.  '                      00166200
        DFHMDF POS=(10,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00166300
               INITIAL='This can be due to any of the following conditiX00166400
               ons:                            '                        00166500
        DFHMDF POS=(11,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00166600
        DFHMDF POS=(12,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00166700
               INITIAL='. A character other than 0-9, A-F was used     X00166800
                                               '                        00166900
        DFHMDF POS=(13,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00167000
               INITIAL='. The last hexidecimal ''pair'' was found to coX00167100
               ntain only a single character     '                      00167200
        DFHMDF POS=(14,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00167300
               INITIAL='. lower-case letters were used instead of the uX00167400
               pper-case ''A'' thru ''F''          '                    00167500
        DFHMDF POS=(15,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00167600
        DFHMDF POS=(16,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00167700
               INITIAL='     When you return from this screen, the ParmX00167800
               s Request Screen will be re-    '                        00167900
        DFHMDF POS=(17,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00168000
               INITIAL='displayed as it was when you left it.  In additX00168100
               ion, the cursor will be placed  '                        00168200
        DFHMDF POS=(18,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00168300
               INITIAL='at the first (or only) field found to be in errX00168400
               or.                             '                        00168500
        DFHMDF POS=(19,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00168600
        DFHMDF POS=(20,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00168700
               INITIAL='     You should, therefore, verify any other ''X00168800
               KEY FIELD CONTENTS'' entered in   '                      00168900
        DFHMDF POS=(21,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00169000
               INITIAL='the optional hex format for possible errors to X00169100
               save time.                      '                        00169200
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00169300
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00169400
        DFHMDF POS=(24,01),LENGTH=79,ATTRB=(ASKIP,BRT),                X00169500
               INITIAL='(All activation keys are handled alike, so presX00169600
               sing any key requests a RETURN.)'                        00169700
*                                                                       00169800
        PRINT  ON,GEN                                                   00169900
        TITLE  'H E L P 4 0 0   -   H E L P   M A P   F O R   " R E S UX00170000
                L T S   D I S P L A Y   S C R E E N "'                  00170100
HELP400 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00170200
        PRINT  ON,NOGEN                                                 00170300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00170400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00170500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00170600
               INITIAL='C O O P E R   I N D U S T R I E S'              00170700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00170800
               INITIAL='DL/I DOS/VS "CALL"'                             00170900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00171000
               INITIAL='ON-LINE'                                        00171100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00171200
               INITIAL='TEST APPLICATION'                               00171300
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00171400
        DFHMDF POS=(04,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00171500
               INITIAL='Screen: '                                       00171600
        DFHMDF POS=(04,10),LENGTH=22,ATTRB=(ASKIP,NORM),               X00171700
               INITIAL='RESULTS DISPLAY SCREEN'                         00171800
        DFHMDF POS=(05,01),LENGTH=10,ATTRB=(ASKIP,BRT),                X00171900
               INITIAL='Question: '                                     00172000
        DFHMDF POS=(05,12),LENGTH=68,ATTRB=(ASKIP,NORM),               X00172100
               INITIAL='Will you please tell me a little more about thiX00172200
               s screen?            '                                   00172300
        DFHMDF POS=(06,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00172400
        DFHMDF POS=(07,01),LENGTH=22,ATTRB=(ASKIP,NORM),               X00172500
               INITIAL='This screen is used to'                         00172600
        DFHMDF POS=(07,24),LENGTH=07,ATTRB=(ASKIP,BRT),                X00172700
               INITIAL='display'                                        00172800
        DFHMDF POS=(07,32),LENGTH=20,ATTRB=(ASKIP,NORM),               X00172900
               INITIAL='the results from the'                           00173000
        DFHMDF POS=(07,53),LENGTH=09,ATTRB=(ASKIP,BRT),                X00173100
               INITIAL='execution'                                      00173200
        DFHMDF POS=(07,63),LENGTH=17,ATTRB=(ASKIP,NORM),               X00173300
               INITIAL='of a call to     '                              00173400
        DFHMDF POS=(08,01),LENGTH=13,ATTRB=(ASKIP,BRT),                X00173500
               INITIAL='DL/I DOS/VS. '                                  00173600
        DFHMDF POS=(08,15),LENGTH=15,ATTRB=(ASKIP,NORM),               X00173700
               INITIAL='This screen may'                                00173800
        DFHMDF POS=(08,31),LENGTH=04,ATTRB=(ASKIP,BRT),                X00173900
               INITIAL='also'                                           00174000
        DFHMDF POS=(08,36),LENGTH=18,ATTRB=(ASKIP,NORM),               X00174100
               INITIAL='be used to execute'                             00174200
        DFHMDF POS=(08,55),LENGTH=10,ATTRB=(ASKIP,BRT),                X00174300
               INITIAL='additional'                                     00174400
        DFHMDF POS=(08,66),LENGTH=06,ATTRB=(ASKIP,NORM),               X00174500
               INITIAL='calls,'                                         00174600
        DFHMDF POS=(08,73),LENGTH=07,ATTRB=(ASKIP,BRT),                X00174700
               INITIAL='without'                                        00174800
        DFHMDF POS=(09,01),LENGTH=09,ATTRB=(ASKIP,NORM),               X00174900
               INITIAL='having to'                                      00175000
        DFHMDF POS=(09,11),LENGTH=06,ATTRB=(ASKIP,BRT),                X00175100
               INITIAL='return'                                         00175200
        DFHMDF POS=(09,18),LENGTH=28,ATTRB=(ASKIP,NORM),               X00175300
               INITIAL='to the Parms Request Screen,'                   00175400
        DFHMDF POS=(09,47),LENGTH=02,ATTRB=(ASKIP,BRT),                X00175500
               INITIAL='if'                                             00175600
        DFHMDF POS=(09,50),LENGTH=19,ATTRB=(ASKIP,NORM),               X00175700
               INITIAL='you wish to use the'                            00175800
        DFHMDF POS=(09,70),LENGTH=04,ATTRB=(ASKIP,BRT),                X00175900
               INITIAL='same'                                           00176000
        DFHMDF POS=(09,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00176100
               INITIAL='PCB  '                                          00176200
        DFHMDF POS=(10,01),LENGTH=03,ATTRB=(ASKIP,BRT),                X00176300
               INITIAL='and'                                            00176400
        DFHMDF POS=(10,05),LENGTH=04,ATTRB=(ASKIP,NORM),               X00176500
               INITIAL='SSAs'                                           00176600
        DFHMDF POS=(10,10),LENGTH=07,ATTRB=(ASKIP,BRT),                X00176700
               INITIAL='already'                                        00176800
        DFHMDF POS=(10,18),LENGTH=29,ATTRB=(ASKIP,NORM),               X00176900
               INITIAL='specified.  The function code'                  00177000
        DFHMDF POS=(10,48),LENGTH=04,ATTRB=(ASKIP,BRT),                X00177100
               INITIAL='may,'                                           00177200
        DFHMDF POS=(10,53),LENGTH=19,ATTRB=(ASKIP,NORM),               X00177300
               INITIAL='however, be changed'                            00177400
        DFHMDF POS=(10,73),LENGTH=02,ATTRB=(ASKIP,BRT),                X00177500
               INITIAL='if'                                             00177600
        DFHMDF POS=(10,76),LENGTH=04,ATTRB=(ASKIP,NORM),               X00177700
               INITIAL='you '                                           00177800
        DFHMDF POS=(11,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00177900
               INITIAL='desire. '                                       00178000
        DFHMDF POS=(11,10),LENGTH=28,ATTRB=(ASKIP,NORM),               X00178100
               INITIAL='Following is a discussion of'                   00178200
        DFHMDF POS=(11,39),LENGTH=04,ATTRB=(ASKIP,BRT),                X00178300
               INITIAL='each'                                           00178400
        DFHMDF POS=(11,44),LENGTH=06,ATTRB=(ASKIP,NORM),               X00178500
               INITIAL='field:'                                         00178600
        DFHMDF POS=(12,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00178700
        DFHMDF POS=(13,01),LENGTH=13,ATTRB=(ASKIP,BRT),                X00178800
               INITIAL='FUNCTION CODE'                                  00178900
        DFHMDF POS=(13,15),LENGTH=03,ATTRB=(ASKIP,NORM),               X00179000
               INITIAL='...'                                            00179100
        DFHMDF POS=(13,19),LENGTH=12,ATTRB=(ASKIP,NORM),               X00179200
               INITIAL='Displays the'                                   00179300
        DFHMDF POS=(13,32),LENGTH=13,ATTRB=(ASKIP,BRT),                X00179400
               INITIAL='function code'                                  00179500
        DFHMDF POS=(13,46),LENGTH=34,ATTRB=(ASKIP,NORM),               X00179600
               INITIAL='from the Parms Request Screen that'             00179700
        DFHMDF POS=(14,16),LENGTH=11,ATTRB=(ASKIP,NORM),               X00179800
               INITIAL='was used to'                                    00179900
        DFHMDF POS=(14,28),LENGTH=07,ATTRB=(ASKIP,BRT),                X00180000
               INITIAL='execute'                                        00180100
        DFHMDF POS=(14,36),LENGTH=14,ATTRB=(ASKIP,NORM),               X00180200
               INITIAL='the call whose'                                 00180300
        DFHMDF POS=(14,51),LENGTH=07,ATTRB=(ASKIP,BRT),                X00180400
               INITIAL='results'                                        00180500
        DFHMDF POS=(14,59),LENGTH=09,ATTRB=(ASKIP,NORM),               X00180600
               INITIAL='are being'                                      00180700
        DFHMDF POS=(14,69),LENGTH=11,ATTRB=(ASKIP,BRT),                X00180800
               INITIAL='displayed. '                                    00180900
        DFHMDF POS=(15,16),LENGTH=30,ATTRB=(ASKIP,NORM),               X00181000
               INITIAL='In addition, this field is for'                 00181100
        DFHMDF POS=(15,47),LENGTH=09,ATTRB=(ASKIP,BRT),                X00181200
               INITIAL='character'                                      00181300
        DFHMDF POS=(15,57),LENGTH=10,ATTRB=(ASKIP,NORM),               X00181400
               INITIAL='input of a'                                     00181500
        DFHMDF POS=(15,68),LENGTH=03,ATTRB=(ASKIP,BRT),                X00181600
               INITIAL='new'                                            00181700
        DFHMDF POS=(15,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00181800
               INITIAL='function'                                       00181900
        DFHMDF POS=(16,16),LENGTH=19,ATTRB=(ASKIP,NORM),               X00182000
               INITIAL='code to be used for'                            00182100
        DFHMDF POS=(16,36),LENGTH=10,ATTRB=(ASKIP,BRT),                X00182200
               INITIAL='additional'                                     00182300
        DFHMDF POS=(16,47),LENGTH=15,ATTRB=(ASKIP,NORM),               X00182400
               INITIAL='calls using the'                                00182500
        DFHMDF POS=(16,63),LENGTH=04,ATTRB=(ASKIP,BRT),                X00182600
               INITIAL='same'                                           00182700
        DFHMDF POS=(16,68),LENGTH=03,ATTRB=(ASKIP,NORM),               X00182800
               INITIAL='PCB'                                            00182900
        DFHMDF POS=(16,72),LENGTH=03,ATTRB=(ASKIP,BRT),                X00183000
               INITIAL='and'                                            00183100
        DFHMDF POS=(16,76),LENGTH=04,ATTRB=(ASKIP,NORM),               X00183200
               INITIAL='SSAs'                                           00183300
        DFHMDF POS=(17,16),LENGTH=07,ATTRB=(ASKIP,BRT),                X00183400
               INITIAL='already'                                        00183500
        DFHMDF POS=(17,24),LENGTH=41,ATTRB=(ASKIP,NORM),               X00183600
               INITIAL='specified.  This field corresponds to the'      00183700
        DFHMDF POS=(17,66),LENGTH=14,ATTRB=(ASKIP,BRT),                X00183800
               INITIAL='''function''    '                               00183900
        DFHMDF POS=(18,16),LENGTH=23,ATTRB=(ASKIP,NORM),               X00184000
               INITIAL='parameter in the normal'                        00184100
        DFHMDF POS=(18,40),LENGTH=04,ATTRB=(ASKIP,BRT),                X00184200
               INITIAL='DL/I'                                           00184300
        DFHMDF POS=(18,45),LENGTH=35,ATTRB=(ASKIP,NORM),               X00184400
               INITIAL='call format.  (Note: If any of the '            00184500
        DFHMDF POS=(19,16),LENGTH=10,ATTRB=(ASKIP,BRT),                X00184600
               INITIAL='"get hold"'                                     00184700
        DFHMDF POS=(19,27),LENGTH=23,ATTRB=(ASKIP,NORM),               X00184800
               INITIAL='functions are used, the'                        00184900
        DFHMDF POS=(19,51),LENGTH=16,ATTRB=(ASKIP,BRT),                X00185000
               INITIAL='SEGMENT I/O AREA'                               00185100
        DFHMDF POS=(19,68),LENGTH=07,ATTRB=(ASKIP,NORM),               X00185200
               INITIAL='will be made'                                   00185300
        DFHMDF POS=(20,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00185400
               INITIAL='available'                                      00185500
        DFHMDF POS=(20,26),LENGTH=03,ATTRB=(ASKIP,NORM),               X00185600
               INITIAL='for'                                            00185700
        DFHMDF POS=(20,30),LENGTH=06,ATTRB=(ASKIP,BRT),                X00185800
               INITIAL='input.'                                         00185900
        DFHMDF POS=(20,37),LENGTH=01,ATTRB=(ASKIP,NORM),               X00186000
               INITIAL=')'                                              00186100
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00186200
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00186300
               INITIAL='(continued)'                                    00186400
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00186500
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00186600
               INITIAL='PF:'                                            00186700
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00186800
               INITIAL='3/15'                                           00186900
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00187000
               INITIAL='Return'                                         00187100
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00187200
               INITIAL='    '                                           00187300
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00187400
               INITIAL='        '                                       00187500
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00187600
               INITIAL='8/20'                                           00187700
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00187800
               INITIAL='Forward'                                        00187900
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00188000
               INITIAL='ENTER:'                                         00188100
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00188200
               INITIAL='Forward'                                        00188300
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00188400
               INITIAL='CLEAR:'                                         00188500
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00188600
               INITIAL='Return'                                         00188700
*                                                                       00188800
        PRINT  ON,GEN                                                   00188900
        TITLE  'H E L P 4 0 1   -   H E L P   M A P   F O R   " R E S UX00189000
                L T S   D I S P L A Y   S C R E E N "'                  00189100
HELP401 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00189200
        PRINT  ON,NOGEN                                                 00189300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00189400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00189500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00189600
               INITIAL='C O O P E R   I N D U S T R I E S'              00189700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00189800
               INITIAL='DL/I DOS/VS "CALL"'                             00189900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00190000
               INITIAL='ON-LINE'                                        00190100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00190200
               INITIAL='TEST APPLICATION'                               00190300
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00190400
               INITIAL='(continued)'                                    00190500
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00190600
        DFHMDF POS=(05,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00190700
               INITIAL='STATUS CODE'                                    00190800
        DFHMDF POS=(05,13),LENGTH=03,ATTRB=(ASKIP,NORM),               X00190900
               INITIAL='...'                                            00191000
        DFHMDF POS=(05,17),LENGTH=12,ATTRB=(ASKIP,NORM),               X00191100
               INITIAL='Displays the'                                   00191200
        DFHMDF POS=(05,30),LENGTH=13,ATTRB=(ASKIP,BRT),                X00191300
               INITIAL='''status code'''                                00191400
        DFHMDF POS=(05,44),LENGTH=08,ATTRB=(ASKIP,NORM),               X00191500
               INITIAL='from the'                                       00191600
        DFHMDF POS=(05,53),LENGTH=08,ATTRB=(ASKIP,BRT),                X00191700
               INITIAL='DL/I PCB'                                       00191800
        DFHMDF POS=(05,62),LENGTH=18,ATTRB=(ASKIP,NORM),               X00191900
               INITIAL='in use at the time'                             00192000
        DFHMDF POS=(06,16),LENGTH=06,ATTRB=(ASKIP,NORM),               X00192100
               INITIAL='of the'                                         00192200
        DFHMDF POS=(06,23),LENGTH=04,ATTRB=(ASKIP,BRT),                X00192300
               INITIAL='last'                                           00192400
        DFHMDF POS=(06,28),LENGTH=33,ATTRB=(ASKIP,NORM),               X00192500
               INITIAL='CALL execution.  This status code'              00192600
        DFHMDF POS=(06,62),LENGTH=10,ATTRB=(ASKIP,BRT),                X00192700
               INITIAL='represents'                                     00192800
        DFHMDF POS=(06,73),LENGTH=07,ATTRB=(ASKIP,NORM),               X00192900
               INITIAL='the    '                                        00193000
        DFHMDF POS=(07,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00193100
               INITIAL='degree'                                         00193200
        DFHMDF POS=(07,23),LENGTH=25,ATTRB=(ASKIP,NORM),               X00193300
               INITIAL='of success or failure (by'                      00193400
        DFHMDF POS=(07,49),LENGTH=04,ATTRB=(ASKIP,BRT),                X00193500
               INITIAL='DL/I'                                           00193600
        DFHMDF POS=(07,54),LENGTH=26,ATTRB=(ASKIP,NORM),               X00193700
               INITIAL='interpretation) of that   '                     00193800
        DFHMDF POS=(08,16),LENGTH=17,ATTRB=(ASKIP,NORM),               X00193900
               INITIAL='CALL''s execution.'                             00194000
        DFHMDF POS=(09,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00194100
               INITIAL='DBD NAME'                                       00194200
        DFHMDF POS=(09,10),LENGTH=05,ATTRB=(ASKIP,NORM),               X00194300
               INITIAL='.....'                                          00194400
        DFHMDF POS=(09,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00194500
               INITIAL='Displays the'                                   00194600
        DFHMDF POS=(09,29),LENGTH=15,ATTRB=(ASKIP,BRT),                X00194700
               INITIAL='''database name'''                              00194800
        DFHMDF POS=(09,45),LENGTH=08,ATTRB=(ASKIP,NORM),               X00194900
               INITIAL='from the'                                       00195000
        DFHMDF POS=(09,54),LENGTH=08,ATTRB=(ASKIP,BRT),                X00195100
               INITIAL='DL/I PCB'                                       00195200
        DFHMDF POS=(09,63),LENGTH=17,ATTRB=(ASKIP,NORM),               X00195300
               INITIAL='in use at the    '                              00195400
        DFHMDF POS=(10,16),LENGTH=11,ATTRB=(ASKIP,NORM),               X00195500
               INITIAL='time of the'                                    00195600
        DFHMDF POS=(10,28),LENGTH=04,ATTRB=(ASKIP,BRT),                X00195700
               INITIAL='last'                                           00195800
        DFHMDF POS=(10,33),LENGTH=35,ATTRB=(ASKIP,NORM),               X00195900
               INITIAL='CALL execution.  This database name'            00196000
        DFHMDF POS=(10,69),LENGTH=11,ATTRB=(ASKIP,BRT),                X00196100
               INITIAL='represents '                                    00196200
        DFHMDF POS=(11,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00196300
               INITIAL='the'                                            00196400
        DFHMDF POS=(11,20),LENGTH=08,ATTRB=(ASKIP,BRT),                X00196500
               INITIAL='DBD name'                                       00196600
        DFHMDF POS=(11,29),LENGTH=07,ATTRB=(ASKIP,NORM),               X00196700
               INITIAL='used to'                                        00196800
        DFHMDF POS=(11,37),LENGTH=09,ATTRB=(ASKIP,BRT),                X00196900
               INITIAL='interpret'                                      00197000
        DFHMDF POS=(11,47),LENGTH=22,ATTRB=(ASKIP,NORM),               X00197100
               INITIAL='that CALL''s execution.'                        00197200
        DFHMDF POS=(12,01),LENGTH=08,ATTRB=(ASKIP,BRT),                X00197300
               INITIAL='SEG NAME'                                       00197400
        DFHMDF POS=(12,10),LENGTH=05,ATTRB=(ASKIP,NORM),               X00197500
               INITIAL='.....'                                          00197600
        DFHMDF POS=(12,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00197700
               INITIAL='Displays the'                                   00197800
        DFHMDF POS=(12,29),LENGTH=14,ATTRB=(ASKIP,BRT),                X00197900
               INITIAL='''segment name'''                               00198000
        DFHMDF POS=(12,44),LENGTH=08,ATTRB=(ASKIP,NORM),               X00198100
               INITIAL='from the'                                       00198200
        DFHMDF POS=(12,53),LENGTH=08,ATTRB=(ASKIP,BRT),                X00198300
               INITIAL='DL/I PCB'                                       00198400
        DFHMDF POS=(12,62),LENGTH=18,ATTRB=(ASKIP,NORM),               X00198500
               INITIAL='in use at the time'                             00198600
        DFHMDF POS=(13,16),LENGTH=06,ATTRB=(ASKIP,NORM),               X00198700
               INITIAL='of the'                                         00198800
        DFHMDF POS=(13,23),LENGTH=04,ATTRB=(ASKIP,BRT),                X00198900
               INITIAL='last'                                           00199000
        DFHMDF POS=(13,28),LENGTH=34,ATTRB=(ASKIP,NORM),               X00199100
               INITIAL='CALL execution.  This segment name'             00199200
        DFHMDF POS=(13,63),LENGTH=10,ATTRB=(ASKIP,BRT),                X00199300
               INITIAL='represents'                                     00199400
        DFHMDF POS=(13,74),LENGTH=03,ATTRB=(ASKIP,NORM),               X00199500
               INITIAL='the'                                            00199600
        DFHMDF POS=(14,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00199700
               INITIAL='lowest'                                         00199800
        DFHMDF POS=(14,23),LENGTH=13,ATTRB=(ASKIP,NORM),               X00199900
               INITIAL='level segment'                                  00200000
        DFHMDF POS=(14,37),LENGTH=07,ATTRB=(ASKIP,BRT),                X00200100
               INITIAL='reached'                                        00200200
        DFHMDF POS=(14,45),LENGTH=35,ATTRB=(ASKIP,NORM),               X00200300
               INITIAL='during that CALL''s execution.  If '            00200400
        DFHMDF POS=(15,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00200500
               INITIAL='the CALL was'                                   00200600
        DFHMDF POS=(15,29),LENGTH=12,ATTRB=(ASKIP,BRT),                X00200700
               INITIAL='successfull,'                                   00200800
        DFHMDF POS=(15,42),LENGTH=17,ATTRB=(ASKIP,NORM),               X00200900
               INITIAL='this reflects the'                              00201000
        DFHMDF POS=(15,60),LENGTH=04,ATTRB=(ASKIP,BRT),                X00201100
               INITIAL='name'                                           00201200
        DFHMDF POS=(15,65),LENGTH=15,ATTRB=(ASKIP,NORM),               X00201300
               INITIAL='of the segment '                                00201400
        DFHMDF POS=(16,16),LENGTH=11,ATTRB=(ASKIP,BRT),                X00201500
               INITIAL='retrieved. '                                    00201600
        DFHMDF POS=(16,28),LENGTH=27,ATTRB=(ASKIP,NORM),               X00201700
               INITIAL='Otherwise this reflects the'                    00201800
        DFHMDF POS=(16,56),LENGTH=04,ATTRB=(ASKIP,BRT),                X00201900
               INITIAL='last'                                           00202000
        DFHMDF POS=(16,61),LENGTH=20,ATTRB=(ASKIP,NORM),               X00202100
               INITIAL='segment, along the '                            00202200
        DFHMDF POS=(17,16),LENGTH=12,ATTRB=(ASKIP,BRT),                X00202300
               INITIAL='hierarchical'                                   00202400
        DFHMDF POS=(17,29),LENGTH=10,ATTRB=(ASKIP,NORM),               X00202500
               INITIAL='path, that'                                     00202600
        DFHMDF POS=(17,40),LENGTH=09,ATTRB=(ASKIP,BRT),                X00202700
               INITIAL='satisfied'                                      00202800
        DFHMDF POS=(17,50),LENGTH=10,ATTRB=(ASKIP,NORM),               X00202900
               INITIAL='that CALL.'                                     00203000
        DFHMDF POS=(18,01),LENGTH=20,ATTRB=(ASKIP,BRT),                X00203100
               INITIAL='SEGMENT LEVEL NUMBER'                           00203200
        DFHMDF POS=(18,22),LENGTH=03,ATTRB=(ASKIP,NORM),               X00203300
               INITIAL='...'                                            00203400
        DFHMDF POS=(18,26),LENGTH=12,ATTRB=(ASKIP,NORM),               X00203500
               INITIAL='Displays the'                                   00203600
        DFHMDF POS=(18,39),LENGTH=22,ATTRB=(ASKIP,BRT),                X00203700
               INITIAL='''segment level number'''                       00203800
        DFHMDF POS=(18,62),LENGTH=08,ATTRB=(ASKIP,NORM),               X00203900
               INITIAL='from the'                                       00204000
        DFHMDF POS=(18,71),LENGTH=09,ATTRB=(ASKIP,BRT),                X00204100
               INITIAL='DL/I PCB '                                      00204200
        DFHMDF POS=(19,16),LENGTH=25,ATTRB=(ASKIP,NORM),               X00204300
               INITIAL='in use at the time of the'                      00204400
        DFHMDF POS=(19,42),LENGTH=04,ATTRB=(ASKIP,BRT),                X00204500
               INITIAL='last'                                           00204600
        DFHMDF POS=(19,47),LENGTH=33,ATTRB=(ASKIP,NORM),               X00204700
               INITIAL='CALL execution.  This segment    '              00204800
        DFHMDF POS=(20,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00204900
               INITIAL='level number'                                   00205000
        DFHMDF POS=(20,29),LENGTH=10,ATTRB=(ASKIP,BRT),                X00205100
               INITIAL='represents '                                    00205200
        DFHMDF POS=(20,40),LENGTH=16,ATTRB=(ASKIP,NORM),               X00205300
               INITIAL='the hierarchical'                               00205400
        DFHMDF POS=(20,57),LENGTH=05,ATTRB=(ASKIP,BRT),                X00205500
               INITIAL='level'                                          00205600
        DFHMDF POS=(20,63),LENGTH=17,ATTRB=(ASKIP,NORM),               X00205700
               INITIAL='number (relative '                              00205800
        DFHMDF POS=(21,16),LENGTH=02,ATTRB=(ASKIP,NORM),               X00205900
               INITIAL='to'                                             00206000
        DFHMDF POS=(21,19),LENGTH=05,ATTRB=(ASKIP,BRT),                X00206100
               INITIAL='zero)'                                          00206200
        DFHMDF POS=(21,25),LENGTH=19,ATTRB=(ASKIP,NORM),               X00206300
               INITIAL='of the segment name'                            00206400
        DFHMDF POS=(21,45),LENGTH=09,ATTRB=(ASKIP,BRT),                X00206500
               INITIAL='displayed'                                      00206600
        DFHMDF POS=(21,55),LENGTH=24,ATTRB=(ASKIP,NORM),               X00206700
               INITIAL='in the ''SEG NAME'' field.'                     00206800
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00206900
               INITIAL='(continued)'                                    00207000
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00207100
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00207200
               INITIAL='PF:'                                            00207300
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00207400
               INITIAL='3/15'                                           00207500
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00207600
               INITIAL='Return'                                         00207700
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00207800
               INITIAL='7/19'                                           00207900
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00208000
               INITIAL='Backward'                                       00208100
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00208200
               INITIAL='8/20'                                           00208300
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00208400
               INITIAL='Forward'                                        00208500
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00208600
               INITIAL='ENTER:'                                         00208700
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00208800
               INITIAL='Forward'                                        00208900
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00209000
               INITIAL='CLEAR:'                                         00209100
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00209200
               INITIAL='Return'                                         00209300
*                                                                       00209400
        PRINT  ON,GEN                                                   00209500
        TITLE  'H E L P 4 0 2   -   H E L P   M A P   F O R   " R E S UX00209600
                L T S   D I S P L A Y   S C R E E N "'                  00209700
HELP402 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00209800
        PRINT  ON,NOGEN                                                 00209900
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00210000
               INITIAL='C L A R K E   D I V I S I O N   -  '            00210100
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00210200
               INITIAL='C O O P E R   I N D U S T R I E S'              00210300
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00210400
               INITIAL='DL/I DOS/VS "CALL"'                             00210500
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00210600
               INITIAL='ON-LINE'                                        00210700
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00210800
               INITIAL='TEST APPLICATION'                               00210900
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00211000
               INITIAL='(continued)'                                    00211100
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00211200
        DFHMDF POS=(05,01),LENGTH=24,ATTRB=(ASKIP,BRT),                X00211300
               INITIAL='SEGMENT SEARCH ARGUMENTS'                       00211400
        DFHMDF POS=(05,26),LENGTH=03,ATTRB=(ASKIP,NORM),               X00211500
               INITIAL='...'                                            00211600
        DFHMDF POS=(05,30),LENGTH=12,ATTRB=(ASKIP,NORM),               X00211700
               INITIAL='Displays the'                                   00211800
        DFHMDF POS=(05,43),LENGTH=06,ATTRB=(ASKIP,BRT),                X00211900
               INITIAL='''ssa''s'                                       00212000
        DFHMDF POS=(05,50),LENGTH=25,ATTRB=(ASKIP,NORM),               X00212100
               INITIAL='in use at the time of the'                      00212200
        DFHMDF POS=(05,76),LENGTH=04,ATTRB=(ASKIP,BRT),                X00212300
               INITIAL='last'                                           00212400
        DFHMDF POS=(06,16),LENGTH=24,ATTRB=(ASKIP,NORM),               X00212500
               INITIAL='CALL execution.  The SSA'                       00212600
        DFHMDF POS=(06,41),LENGTH=10,ATTRB=(ASKIP,BRT),                X00212700
               INITIAL='parameters'                                     00212800
        DFHMDF POS=(06,52),LENGTH=14,ATTRB=(ASKIP,NORM),               X00212900
               INITIAL='entered on the'                                 00213000
        DFHMDF POS=(06,67),LENGTH=13,ATTRB=(ASKIP,BRT),                X00213100
               INITIAL='Parms Request'                                  00213200
        DFHMDF POS=(07,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00213300
               INITIAL='Screen'                                         00213400
        DFHMDF POS=(07,23),LENGTH=19,ATTRB=(ASKIP,NORM),               X00213500
               INITIAL='are arranged in the'                            00213600
        DFHMDF POS=(07,43),LENGTH=06,ATTRB=(ASKIP,BRT),                X00213700
               INITIAL='normal'                                         00213800
        DFHMDF POS=(07,50),LENGTH=15,ATTRB=(ASKIP,NORM),               X00213900
               INITIAL='DL/I format and'                                00214000
        DFHMDF POS=(07,66),LENGTH=09,ATTRB=(ASKIP,BRT),                X00214100
               INITIAL='displayed'                                      00214200
        DFHMDF POS=(07,76),LENGTH=04,ATTRB=(ASKIP,NORM),               X00214300
               INITIAL='on  '                                           00214400
        DFHMDF POS=(08,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00214500
               INITIAL='the'                                            00214600
        DFHMDF POS=(08,20),LENGTH=04,ATTRB=(ASKIP,BRT),                X00214700
               INITIAL='five'                                           00214800
        DFHMDF POS=(08,25),LENGTH=34,ATTRB=(ASKIP,NORM),               X00214900
               INITIAL='lines following the title.  Due to'             00215000
        DFHMDF POS=(08,60),LENGTH=05,ATTRB=(ASKIP,BRT),                X00215100
               INITIAL='space'                                          00215200
        DFHMDF POS=(08,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00215300
               INITIAL='limitations, '                                  00215400
        DFHMDF POS=(09,16),LENGTH=04,ATTRB=(ASKIP,BRT),                X00215500
               INITIAL='only'                                           00215600
        DFHMDF POS=(09,21),LENGTH=09,ATTRB=(ASKIP,NORM),               X00215700
               INITIAL='the first'                                      00215800
        DFHMDF POS=(09,31),LENGTH=02,ATTRB=(ASKIP,BRT),                X00215900
               INITIAL='79'                                             00216000
        DFHMDF POS=(09,34),LENGTH=28,ATTRB=(ASKIP,NORM),               X00216100
               INITIAL='characters of the associated'                   00216200
        DFHMDF POS=(09,63),LENGTH=03,ATTRB=(ASKIP,BRT),                X00216300
               INITIAL='SSA'                                            00216400
        DFHMDF POS=(09,67),LENGTH=13,ATTRB=(ASKIP,NORM),               X00216500
               INITIAL='is displayed.'                                  00216600
        DFHMDF POS=(10,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00216700
               INITIAL='The'                                            00216800
        DFHMDF POS=(10,20),LENGTH=04,ATTRB=(ASKIP,BRT),                X00216900
               INITIAL='full'                                           00217000
        DFHMDF POS=(10,25),LENGTH=03,ATTRB=(ASKIP,NORM),               X00217100
               INITIAL='and'                                            00217200
        DFHMDF POS=(10,29),LENGTH=08,ATTRB=(ASKIP,BRT),                X00217300
               INITIAL='complete'                                       00217400
        DFHMDF POS=(10,38),LENGTH=20,ATTRB=(ASKIP,NORM),               X00217500
               INITIAL='SSA was used for the'                           00217600
        DFHMDF POS=(10,59),LENGTH=05,ATTRB=(ASKIP,BRT),                X00217700
               INITIAL='CALL,'                                          00217800
        DFHMDF POS=(10,65),LENGTH=08,ATTRB=(ASKIP,NORM),               X00217900
               INITIAL='however.'                                       00218000
        DFHMDF POS=(11,01),LENGTH=25,ATTRB=(ASKIP,BRT),                X00218100
               INITIAL='KEY FEED BACK AREA LENGTH'                      00218200
        DFHMDF POS=(11,27),LENGTH=03,ATTRB=(ASKIP,NORM),               X00218300
               INITIAL='...'                                            00218400
        DFHMDF POS=(11,31),LENGTH=12,ATTRB=(ASKIP,NORM),               X00218500
               INITIAL='Displays the'                                   00218600
        DFHMDF POS=(11,44),LENGTH=30,ATTRB=(ASKIP,BRT),                X00218700
               INITIAL='''length of key feed back area'''               00218800
        DFHMDF POS=(11,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00218900
               INITIAL='from '                                          00219000
        DFHMDF POS=(12,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00219100
               INITIAL='the'                                            00219200
        DFHMDF POS=(12,20),LENGTH=08,ATTRB=(ASKIP,BRT),                X00219300
               INITIAL='DL/I PCB'                                       00219400
        DFHMDF POS=(12,29),LENGTH=25,ATTRB=(ASKIP,NORM),               X00219500
               INITIAL='in use at the time of the'                      00219600
        DFHMDF POS=(12,55),LENGTH=04,ATTRB=(ASKIP,BRT),                X00219700
               INITIAL='last'                                           00219800
        DFHMDF POS=(12,60),LENGTH=20,ATTRB=(ASKIP,NORM),               X00219900
               INITIAL='CALL execution.     '                           00220000
        DFHMDF POS=(13,16),LENGTH=30,ATTRB=(ASKIP,NORM),               X00220100
               INITIAL='This key feed back area length'                 00220200
        DFHMDF POS=(13,47),LENGTH=10,ATTRB=(ASKIP,BRT),                X00220300
               INITIAL='represents'                                     00220400
        DFHMDF POS=(13,58),LENGTH=03,ATTRB=(ASKIP,NORM),               X00220500
               INITIAL='the'                                            00220600
        DFHMDF POS=(13,62),LENGTH=07,ATTRB=(ASKIP,BRT),                X00220700
               INITIAL='current'                                        00220800
        DFHMDF POS=(13,70),LENGTH=10,ATTRB=(ASKIP,NORM),               X00220900
               INITIAL='length of '                                     00221000
        DFHMDF POS=(14,16),LENGTH=03,ATTRB=(ASKIP,NORM),               X00221100
               INITIAL='the'                                            00221200
        DFHMDF POS=(14,20),LENGTH=12,ATTRB=(ASKIP,BRT),                X00221300
               INITIAL='concatinated'                                   00221400
        DFHMDF POS=(14,33),LENGTH=07,ATTRB=(ASKIP,NORM),               X00221500
               INITIAL='key (by'                                        00221600
        DFHMDF POS=(14,41),LENGTH=04,ATTRB=(ASKIP,BRT),                X00221700
               INITIAL='DL/I'                                           00221800
        DFHMDF POS=(14,46),LENGTH=34,ATTRB=(ASKIP,NORM),               X00221900
               INITIAL='interpretation) displayed in the  '             00222000
        DFHMDF POS=(15,16),LENGTH=20,ATTRB=(ASKIP,BRT),                X00222100
               INITIAL='''KEY FEED BACK AREA'''                         00222200
        DFHMDF POS=(15,37),LENGTH=21,ATTRB=(ASKIP,NORM),               X00222300
               INITIAL='described below.  The'                          00222400
        DFHMDF POS=(15,59),LENGTH=06,ATTRB=(ASKIP,BRT),                X00222500
               INITIAL='actual'                                         00222600
        DFHMDF POS=(15,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00222700
               INITIAL='length of the '                                 00222800
        DFHMDF POS=(16,16),LENGTH=18,ATTRB=(ASKIP,NORM),               X00222900
               INITIAL='Key Feed Back Area'                             00223000
        DFHMDF POS=(16,35),LENGTH=03,ATTRB=(ASKIP,BRT),                X00223100
               INITIAL='may'                                            00223200
        DFHMDF POS=(16,39),LENGTH=02,ATTRB=(ASKIP,NORM),               X00223300
               INITIAL='be'                                             00223400
        DFHMDF POS=(16,42),LENGTH=07,ATTRB=(ASKIP,BRT),                X00223500
               INITIAL='greater'                                        00223600
        DFHMDF POS=(16,50),LENGTH=25,ATTRB=(ASKIP,NORM),               X00223700
               INITIAL='than this number, however'                      00223800
        DFHMDF POS=(16,76),LENGTH=04,ATTRB=(ASKIP,BRT),                X00223900
               INITIAL='DL/I'                                           00224000
        DFHMDF POS=(17,16),LENGTH=25,ATTRB=(ASKIP,NORM),               X00224100
               INITIAL='informs the caller of the'                      00224200
        DFHMDF POS=(17,42),LENGTH=07,ATTRB=(ASKIP,BRT),                X00224300
               INITIAL='current'                                        00224400
        DFHMDF POS=(17,50),LENGTH=17,ATTRB=(ASKIP,NORM),               X00224500
               INITIAL='amount in use for'                              00224600
        DFHMDF POS=(17,68),LENGTH=04,ATTRB=(ASKIP,BRT),                X00224700
               INITIAL='that'                                           00224800
        DFHMDF POS=(17,73),LENGTH=05,ATTRB=(ASKIP,NORM),               X00224900
               INITIAL='CALL.'                                          00225000
        DFHMDF POS=(18,01),LENGTH=18,ATTRB=(ASKIP,BRT),                X00225100
               INITIAL='KEY FEED BACK AREA'                             00225200
        DFHMDF POS=(18,20),LENGTH=03,ATTRB=(ASKIP,NORM),               X00225300
               INITIAL='...'                                            00225400
        DFHMDF POS=(18,24),LENGTH=12,ATTRB=(ASKIP,NORM),               X00225500
               INITIAL='Displays the'                                   00225600
        DFHMDF POS=(18,37),LENGTH=20,ATTRB=(ASKIP,BRT),                X00225700
               INITIAL='''key feed back area'''                         00225800
        DFHMDF POS=(18,58),LENGTH=08,ATTRB=(ASKIP,NORM),               X00225900
               INITIAL='from the'                                       00226000
        DFHMDF POS=(18,67),LENGTH=08,ATTRB=(ASKIP,BRT),                X00226100
               INITIAL='DL/I PCB'                                       00226200
        DFHMDF POS=(18,76),LENGTH=04,ATTRB=(ASKIP,NORM),               X00226300
               INITIAL='in  '                                           00226400
        DFHMDF POS=(19,16),LENGTH=22,ATTRB=(ASKIP,NORM),               X00226500
               INITIAL='use at the time of the'                         00226600
        DFHMDF POS=(19,39),LENGTH=04,ATTRB=(ASKIP,BRT),                X00226700
               INITIAL='last'                                           00226800
        DFHMDF POS=(19,44),LENGTH=36,ATTRB=(ASKIP,NORM),               X00226900
               INITIAL='CALL execution.  This key feed back '           00227000
        DFHMDF POS=(20,16),LENGTH=04,ATTRB=(ASKIP,NORM),               X00227100
               INITIAL='area'                                           00227200
        DFHMDF POS=(20,21),LENGTH=08,ATTRB=(ASKIP,BRT),                X00227300
               INITIAL='reflects'                                       00227400
        DFHMDF POS=(20,30),LENGTH=03,ATTRB=(ASKIP,NORM),               X00227500
               INITIAL='the'                                            00227600
        DFHMDF POS=(20,34),LENGTH=12,ATTRB=(ASKIP,BRT),                X00227700
               INITIAL='concatinated'                                   00227800
        DFHMDF POS=(20,47),LENGTH=24,ATTRB=(ASKIP,NORM),               X00227900
               INITIAL='key of the segment whose'                       00228000
        DFHMDF POS=(20,72),LENGTH=04,ATTRB=(ASKIP,BRT),                X00228100
               INITIAL='name'                                           00228200
        DFHMDF POS=(20,77),LENGTH=03,ATTRB=(ASKIP,NORM),               X00228300
               INITIAL='is '                                            00228400
        DFHMDF POS=(21,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00228500
               INITIAL='displayed'                                      00228600
        DFHMDF POS=(21,26),LENGTH=06,ATTRB=(ASKIP,NORM),               X00228700
               INITIAL='in the'                                         00228800
        DFHMDF POS=(21,33),LENGTH=10,ATTRB=(ASKIP,BRT),                X00228900
               INITIAL='''SEG NAME'''                                   00229000
        DFHMDF POS=(21,44),LENGTH=06,ATTRB=(ASKIP,NORM),               X00229100
               INITIAL='field.'                                         00229200
        DFHMDF POS=(22,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00229300
               INITIAL='(continued)'                                    00229400
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00229500
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00229600
               INITIAL='PF:'                                            00229700
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00229800
               INITIAL='3/15'                                           00229900
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00230000
               INITIAL='Return'                                         00230100
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00230200
               INITIAL='7/19'                                           00230300
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00230400
               INITIAL='Backward'                                       00230500
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00230600
               INITIAL='8/20'                                           00230700
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00230800
               INITIAL='Forward'                                        00230900
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00231000
               INITIAL='ENTER:'                                         00231100
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00231200
               INITIAL='Forward'                                        00231300
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00231400
               INITIAL='CLEAR:'                                         00231500
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00231600
               INITIAL='Return'                                         00231700
*                                                                       00231800
        PRINT  ON,GEN                                                   00231900
        TITLE  'H E L P 4 0 3   -   H E L P   M A P   F O R   " R E S UX00232000
                L T S   D I S P L A Y   S C R E E N "'                  00232100
HELP403 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00232200
        PRINT  ON,NOGEN                                                 00232300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00232400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00232500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00232600
               INITIAL='C O O P E R   I N D U S T R I E S'              00232700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00232800
               INITIAL='DL/I DOS/VS "CALL"'                             00232900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00233000
               INITIAL='ON-LINE'                                        00233100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00233200
               INITIAL='TEST APPLICATION'                               00233300
        DFHMDF POS=(03,01),LENGTH=11,ATTRB=(ASKIP,BRT),                X00233400
               INITIAL='(continued)'                                    00233500
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00233600
        DFHMDF POS=(05,01),LENGTH=23,ATTRB=(ASKIP,BRT),                X00233700
               INITIAL='SEGMENT I/O AREA LENGTH'                        00233800
        DFHMDF POS=(05,25),LENGTH=03,ATTRB=(ASKIP,NORM),               X00233900
               INITIAL='...'                                            00234000
        DFHMDF POS=(05,29),LENGTH=12,ATTRB=(ASKIP,NORM),               X00234100
               INITIAL='Displays the'                                   00234200
        DFHMDF POS=(05,42),LENGTH=06,ATTRB=(ASKIP,BRT),                X00234300
               INITIAL='length'                                         00234400
        DFHMDF POS=(05,49),LENGTH=06,ATTRB=(ASKIP,NORM),               X00234500
               INITIAL='of the'                                         00234600
        DFHMDF POS=(05,56),LENGTH=18,ATTRB=(ASKIP,BRT),                X00234700
               INITIAL='''SEGMENT I/O AREA'''                           00234800
        DFHMDF POS=(05,75),LENGTH=05,ATTRB=(ASKIP,NORM),               X00234900
               INITIAL='that '                                          00235000
        DFHMDF POS=(06,16),LENGTH=12,ATTRB=(ASKIP,NORM),               X00235100
               INITIAL='is displayed'                                   00235200
        DFHMDF POS=(06,29),LENGTH=07,ATTRB=(ASKIP,BRT),                X00235300
               INITIAL='below. '                                        00235400
        DFHMDF POS=(06,37),LENGTH=28,ATTRB=(ASKIP,NORM),               X00235500
               INITIAL='This segment i/o area length'                   00235600
        DFHMDF POS=(06,66),LENGTH=10,ATTRB=(ASKIP,BRT),                X00235700
               INITIAL='represents'                                     00235800
        DFHMDF POS=(06,77),LENGTH=03,ATTRB=(ASKIP,NORM),               X00235900
               INITIAL='the'                                            00236000
        DFHMDF POS=(07,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00236100
               INITIAL='length'                                         00236200
        DFHMDF POS=(07,23),LENGTH=07,ATTRB=(ASKIP,NORM),               X00236300
               INITIAL='(by the'                                        00236400
        DFHMDF POS=(07,31),LENGTH=09,ATTRB=(ASKIP,BRT),                X00236500
               INITIAL='program''s'                                     00236600
        DFHMDF POS=(07,41),LENGTH=22,ATTRB=(ASKIP,NORM),               X00236700
               INITIAL='interpretation) of the'                         00236800
        DFHMDF POS=(07,64),LENGTH=07,ATTRB=(ASKIP,BRT),                X00236900
               INITIAL='segment'                                        00237000
        DFHMDF POS=(07,72),LENGTH=08,ATTRB=(ASKIP,NORM),               X00237100
               INITIAL='re-     '                                       00237200
        DFHMDF POS=(08,16),LENGTH=18,ATTRB=(ASKIP,NORM),               X00237300
               INITIAL='trieved during the'                             00237400
        DFHMDF POS=(08,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00237500
               INITIAL='last'                                           00237600
        DFHMDF POS=(08,40),LENGTH=27,ATTRB=(ASKIP,NORM),               X00237700
               INITIAL='successfull CALL execution.'                    00237800
        DFHMDF POS=(09,01),LENGTH=30,ATTRB=(ASKIP,BRT),                X00237900
               INITIAL='SEGMENT I/O AREA (dump format)'                 00238000
        DFHMDF POS=(09,32),LENGTH=03,ATTRB=(ASKIP,NORM),               X00238100
               INITIAL='...'                                            00238200
        DFHMDF POS=(09,36),LENGTH=12,ATTRB=(ASKIP,NORM),               X00238300
               INITIAL='Displays (in'                                   00238400
        DFHMDF POS=(09,49),LENGTH=03,ATTRB=(ASKIP,BRT),                X00238500
               INITIAL='hex'                                            00238600
        DFHMDF POS=(09,53),LENGTH=03,ATTRB=(ASKIP,NORM),               X00238700
               INITIAL='and'                                            00238800
        DFHMDF POS=(09,57),LENGTH=09,ATTRB=(ASKIP,BRT),                X00238900
               INITIAL='character'                                      00239000
        DFHMDF POS=(09,67),LENGTH=13,ATTRB=(ASKIP,NORM),               X00239100
               INITIAL='formats) the '                                  00239200
        DFHMDF POS=(10,16),LENGTH=08,ATTRB=(ASKIP,BRT),                X00239300
               INITIAL='contents'                                       00239400
        DFHMDF POS=(10,25),LENGTH=35,ATTRB=(ASKIP,NORM),               X00239500
               INITIAL='of the segment retrieved during the'            00239600
        DFHMDF POS=(10,61),LENGTH=04,ATTRB=(ASKIP,BRT),                X00239700
               INITIAL='last'                                           00239800
        DFHMDF POS=(10,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00239900
               INITIAL='successfull   '                                 00240000
        DFHMDF POS=(11,16),LENGTH=29,ATTRB=(ASKIP,NORM),               X00240100
               INITIAL='CALL execution.  This area is'                  00240200
        DFHMDF POS=(11,46),LENGTH=10,ATTRB=(ASKIP,BRT),                X00240300
               INITIAL='scrollable'                                     00240400
        DFHMDF POS=(11,57),LENGTH=14,ATTRB=(ASKIP,NORM),               X00240500
               INITIAL='if the segment'                                 00240600
        DFHMDF POS=(11,72),LENGTH=08,ATTRB=(ASKIP,BRT),                X00240700
               INITIAL='length  '                                       00240800
        DFHMDF POS=(12,16),LENGTH=02,ATTRB=(ASKIP,NORM),               X00240900
               INITIAL='is'                                             00241000
        DFHMDF POS=(12,19),LENGTH=07,ATTRB=(ASKIP,BRT),                X00241100
               INITIAL='greater'                                        00241200
        DFHMDF POS=(12,27),LENGTH=04,ATTRB=(ASKIP,NORM),               X00241300
               INITIAL='than'                                           00241400
        DFHMDF POS=(12,32),LENGTH=03,ATTRB=(ASKIP,BRT),                X00241500
               INITIAL='128'                                            00241600
        DFHMDF POS=(12,36),LENGTH=28,ATTRB=(ASKIP,NORM),               X00241700
               INITIAL='bytes.  In addition, after a'                   00241800
        DFHMDF POS=(12,65),LENGTH=04,ATTRB=(ASKIP,BRT),                X00241900
               INITIAL='CALL'                                           00242000
        DFHMDF POS=(12,70),LENGTH=10,ATTRB=(ASKIP,NORM),               X00242100
               INITIAL='has been  '                                     00242200
        DFHMDF POS=(13,16),LENGTH=14,ATTRB=(ASKIP,NORM),               X00242300
               INITIAL='executed using'                                 00242400
        DFHMDF POS=(13,31),LENGTH=03,ATTRB=(ASKIP,BRT),                X00242500
               INITIAL='any'                                            00242600
        DFHMDF POS=(13,35),LENGTH=06,ATTRB=(ASKIP,NORM),               X00242700
               INITIAL='of the'                                         00242800
        DFHMDF POS=(13,42),LENGTH=10,ATTRB=(ASKIP,BRT),                X00242900
               INITIAL='"get hold"'                                     00243000
        DFHMDF POS=(13,53),LENGTH=20,ATTRB=(ASKIP,NORM),               X00243100
               INITIAL='functions, this area'                           00243200
        DFHMDF POS=(13,74),LENGTH=06,ATTRB=(ASKIP,BRT),                X00243300
               INITIAL='is    '                                         00243400
        DFHMDF POS=(14,16),LENGTH=18,ATTRB=(ASKIP,NORM),               X00243500
               INITIAL='made available for'                             00243600
        DFHMDF POS=(14,35),LENGTH=05,ATTRB=(ASKIP,BRT),                X00243700
               INITIAL='input'                                          00243800
        DFHMDF POS=(14,41),LENGTH=13,ATTRB=(ASKIP,NORM),               X00243900
               INITIAL='to facilitate'                                  00244000
        DFHMDF POS=(14,55),LENGTH=07,ATTRB=(ASKIP,BRT),                X00244100
               INITIAL='updates'                                        00244200
        DFHMDF POS=(14,63),LENGTH=17,ATTRB=(ASKIP,NORM),               X00244300
               INITIAL='to the segment   '                              00244400
        DFHMDF POS=(15,16),LENGTH=08,ATTRB=(ASKIP,BRT),                X00244500
               INITIAL='contents'                                       00244600
        DFHMDF POS=(15,25),LENGTH=11,ATTRB=(ASKIP,NORM),               X00244700
               INITIAL='(this would'                                    00244800
        DFHMDF POS=(15,37),LENGTH=08,ATTRB=(ASKIP,BRT),                X00244900
               INITIAL='normally'                                       00245000
        DFHMDF POS=(15,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00245100
               INITIAL='be followed by a'                               00245200
        DFHMDF POS=(15,63),LENGTH=06,ATTRB=(ASKIP,BRT),                X00245300
               INITIAL='"REPL"'                                         00245400
        DFHMDF POS=(15,70),LENGTH=10,ATTRB=(ASKIP,NORM),               X00245500
               INITIAL='CALL).  If'                                     00245600
        DFHMDF POS=(16,16),LENGTH=07,ATTRB=(ASKIP,NORM),               X00245700
               INITIAL='updates'                                        00245800
        DFHMDF POS=(16,24),LENGTH=03,ATTRB=(ASKIP,BRT),                X00245900
               INITIAL='are'                                            00246000
        DFHMDF POS=(16,28),LENGTH=19,ATTRB=(ASKIP,NORM),               X00246100
               INITIAL='made, remember that'                            00246200
        DFHMDF POS=(16,48),LENGTH=12,ATTRB=(ASKIP,BRT),                X00246300
               INITIAL='(internally)'                                   00246400
        DFHMDF POS=(16,61),LENGTH=19,ATTRB=(ASKIP,NORM),               X00246500
               INITIAL='the changes to the '                            00246600
        DFHMDF POS=(17,16),LENGTH=26,ATTRB=(ASKIP,NORM),               X00246700
               INITIAL='segment are made using the'                     00246800
        DFHMDF POS=(17,43),LENGTH=09,ATTRB=(ASKIP,BRT),                X00246900
               INITIAL='character'                                      00247000
        DFHMDF POS=(17,53),LENGTH=19,ATTRB=(ASKIP,NORM),               X00247100
               INITIAL='display first, then'                            00247200
        DFHMDF POS=(17,73),LENGTH=07,ATTRB=(ASKIP,BRT),                X00247300
               INITIAL='fol-   '                                        00247400
        DFHMDF POS=(18,16),LENGTH=05,ATTRB=(ASKIP,BRT),                X00247500
               INITIAL='lowed'                                          00247600
        DFHMDF POS=(18,22),LENGTH=06,ATTRB=(ASKIP,NORM),               X00247700
               INITIAL='by the'                                         00247800
        DFHMDF POS=(18,29),LENGTH=03,ATTRB=(ASKIP,BRT),                X00247900
               INITIAL='hex'                                            00248000
        DFHMDF POS=(18,33),LENGTH=26,ATTRB=(ASKIP,NORM),               X00248100
               INITIAL='display.  Hence, character'                     00248200
        DFHMDF POS=(18,60),LENGTH=03,ATTRB=(ASKIP,BRT),                X00248300
               INITIAL='and'                                            00248400
        DFHMDF POS=(18,64),LENGTH=16,ATTRB=(ASKIP,NORM),               X00248500
               INITIAL='hex updates made'                               00248600
        DFHMDF POS=(19,16),LENGTH=06,ATTRB=(ASKIP,NORM),               X00248700
               INITIAL='to the'                                         00248800
        DFHMDF POS=(19,23),LENGTH=04,ATTRB=(ASKIP,BRT),                X00248900
               INITIAL='same'                                           00249000
        DFHMDF POS=(19,28),LENGTH=26,ATTRB=(ASKIP,NORM),               X00249100
               INITIAL='4-byte area will result in'                     00249200
        DFHMDF POS=(19,55),LENGTH=04,ATTRB=(ASKIP,BRT),                X00249300
               INITIAL='only'                                           00249400
        DFHMDF POS=(19,60),LENGTH=20,ATTRB=(ASKIP,NORM),               X00249500
               INITIAL='the hex updates     '                           00249600
        DFHMDF POS=(20,16),LENGTH=06,ATTRB=(ASKIP,BRT),                X00249700
               INITIAL='taking'                                         00249800
        DFHMDF POS=(20,23),LENGTH=32,ATTRB=(ASKIP,NORM),               X00249900
               INITIAL='effect.  (Note: Be aware, during'               00250000
        DFHMDF POS=(20,56),LENGTH=09,ATTRB=(ASKIP,BRT),                X00250100
               INITIAL='character'                                      00250200
        DFHMDF POS=(20,66),LENGTH=14,ATTRB=(ASKIP,NORM),               X00250300
               INITIAL='updates, that '                                 00250400
        DFHMDF POS=(21,16),LENGTH=02,ATTRB=(ASKIP,BRT),                X00250500
               INITIAL='no'                                             00250600
        DFHMDF POS=(21,19),LENGTH=10,ATTRB=(ASKIP,NORM),               X00250700
               INITIAL='upper-case'                                     00250800
        DFHMDF POS=(21,30),LENGTH=11,ATTRB=(ASKIP,BRT),                X00250900
               INITIAL='translation'                                    00251000
        DFHMDF POS=(21,42),LENGTH=21,ATTRB=(ASKIP,NORM),               X00251100
               INITIAL='will take place.  You'                          00251200
        DFHMDF POS=(21,64),LENGTH=04,ATTRB=(ASKIP,BRT),                X00251300
               INITIAL='must'                                           00251400
        DFHMDF POS=(21,69),LENGTH=11,ATTRB=(ASKIP,NORM),               X00251500
               INITIAL='use the    '                                    00251600
        DFHMDF POS=(22,16),LENGTH=09,ATTRB=(ASKIP,BRT),                X00251700
               INITIAL='SHIFT KEY'                                      00251800
        DFHMDF POS=(22,26),LENGTH=30,ATTRB=(ASKIP,NORM),               X00251900
               INITIAL='when upper-case characters are'                 00252000
        DFHMDF POS=(22,57),LENGTH=08,ATTRB=(ASKIP,BRT),                X00252100
               INITIAL='desired.'                                       00252200
        DFHMDF POS=(22,66),LENGTH=01,ATTRB=(ASKIP,NORM),               X00252300
               INITIAL=')'                                              00252400
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00252500
        DFHMDF POS=(24,01),LENGTH=03,ATTRB=(ASKIP,NORM),               X00252600
               INITIAL='PF:'                                            00252700
        DFHMDF POS=(24,05),LENGTH=04,ATTRB=(ASKIP,BRT),                X00252800
               INITIAL='3/15'                                           00252900
        DFHMDF POS=(24,10),LENGTH=06,ATTRB=(ASKIP,NORM),               X00253000
               INITIAL='Return'                                         00253100
        DFHMDF POS=(24,19),LENGTH=04,ATTRB=(ASKIP,BRT),                X00253200
               INITIAL='7/19'                                           00253300
        DFHMDF POS=(24,24),LENGTH=08,ATTRB=(ASKIP,NORM),               X00253400
               INITIAL='Backward'                                       00253500
        DFHMDF POS=(24,35),LENGTH=04,ATTRB=(ASKIP,BRT),                X00253600
               INITIAL='    '                                           00253700
        DFHMDF POS=(24,40),LENGTH=07,ATTRB=(ASKIP,NORM),               X00253800
               INITIAL='       '                                        00253900
        DFHMDF POS=(24,50),LENGTH=06,ATTRB=(ASKIP,BRT),                X00254000
               INITIAL='ENTER:'                                         00254100
        DFHMDF POS=(24,57),LENGTH=07,ATTRB=(ASKIP,NORM),               X00254200
               INITIAL='Return '                                        00254300
        DFHMDF POS=(24,67),LENGTH=06,ATTRB=(ASKIP,BRT),                X00254400
               INITIAL='CLEAR:'                                         00254500
        DFHMDF POS=(24,74),LENGTH=06,ATTRB=(ASKIP,NORM),               X00254600
               INITIAL='Return'                                         00254700
*                                                                       00254800
        PRINT  ON,GEN                                                   00254900
        TITLE  'E R O R 4 0 4   -   E R R O R   M A P   F O R   " S E GX00255000
                M E N T   I / O   A R E A "   F I E L D'                00255100
EROR404 DFHMDI SIZE=(24,80),JUSTIFY=(FIRST,LEFT)                        00255200
        PRINT  ON,NOGEN                                                 00255300
        DFHMDF POS=(01,06),LENGTH=35,ATTRB=(ASKIP,BRT),                X00255400
               INITIAL='C L A R K E   D I V I S I O N   -  '            00255500
        DFHMDF POS=(01,42),LENGTH=33,ATTRB=(ASKIP,BRT),                X00255600
               INITIAL='C O O P E R   I N D U S T R I E S'              00255700
        DFHMDF POS=(02,19),LENGTH=18,ATTRB=(ASKIP,NORM),               X00255800
               INITIAL='DL/I DOS/VS "CALL"'                             00255900
        DFHMDF POS=(02,38),LENGTH=07,ATTRB=(ASKIP,BRT),                X00256000
               INITIAL='ON-LINE'                                        00256100
        DFHMDF POS=(02,46),LENGTH=16,ATTRB=(ASKIP,NORM),               X00256200
               INITIAL='TEST APPLICATION'                               00256300
        DFHMDF POS=(03,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00256400
        DFHMDF POS=(04,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00256500
        DFHMDF POS=(05,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00256600
        DFHMDF POS=(06,26),LENGTH=23,ATTRB=(ASKIP,NORM),               X00256700
               INITIAL='* * *   W A R N I N G   * * *'                  00256800
        DFHMDF POS=(07,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00256900
        DFHMDF POS=(08,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00257000
               INITIAL='     While updating the hex portion of the SegmX00257100
               ent I/O Area, you entered an    '                        00257200
        DFHMDF POS=(09,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00257300
               INITIAL='invalid hexidecimal value.  Naturally, this chaX00257400
               nge cannot be applied.          '                        00257500
        DFHMDF POS=(10,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00257600
        DFHMDF POS=(11,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00257700
               INITIAL='     When you return from this screen, the ResuX00257800
               lts Display Screen will be re-  '                        00257900
        DFHMDF POS=(12,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00258000
               INITIAL='displayed exactly as you left it.  The only excX00258100
               eption to this, is that the hex '                        00258200
        DFHMDF POS=(13,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00258300
               INITIAL='portion of the display will have one or more 4-X00258400
               byte (8 character positions)    '                        00258500
        DFHMDF POS=(14,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00258600
               INITIAL='areas high-lighted.  These areas denote those fX00258700
               ields which were found to have  '                        00258800
        DFHMDF POS=(15,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00258900
               INITIAL='invalid changes made to them.  In addition, theX00259000
               se areas will be redisplayed    '                        00259100
        DFHMDF POS=(16,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00259200
               INITIAL='as they were before those invalid hexidecimal cX00259300
               hanges were attempted.  However,'                        00259400
        DFHMDF POS=(17,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00259500
               INITIAL='any and all other valid changes (even changes tX00259600
               o the same 4-byte area in the   '                        00259700
        DFHMDF POS=(18,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00259800
               INITIAL='character display portion) will have been appliX00259900
               ed to this new display.         '                        00260000
        DFHMDF POS=(19,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00260100
        DFHMDF POS=(20,01),LENGTH=79,ATTRB=(ASKIP,NORM),               X00260200
               INITIAL='     You should, therefore, verify everything bX00260300
               efore proceding with the update.'                        00260400
        DFHMDF POS=(21,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00260500
        DFHMDF POS=(22,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00260600
        DFHMDF POS=(23,01),LENGTH=01,ATTRB=(ASKIP,NORM),INITIAL=' '     00260700
        DFHMDF POS=(24,01),LENGTH=79,ATTRB=(ASKIP,BRT),                X00260800
               INITIAL='(All activation keys are handled alike, so presX00260900
               sing any key requests a RETURN.)'                        00261000
*                                                                       00261100
        PRINT  ON,GEN                                                   00261200
        TITLE  'D L I T M S 1   -   M A I N   H E L P / E R R O R   M AX00261300
                P S E T   F O R   D L I T P G M'                        00261400
        DFHMSD TYPE=FINAL                                               00261500
        BKEND                                                           00261600
/*                                                                      0026170
* STEP # 2 - DFHMSD TYPE=MAP                                            00261800
// LIBDEF CL,TO=USRCL5,TEMP                                             0026190
// OPTION SYSPARM='MAP',CATAL,NOXREF                                    0026200
   PHASE  DLITMS1,*                                                     00262100
// EXEC   ASSEMBLY,SIZE=256K                                            0026220
   COPY   DLITMS1                                                       00262300
   END                                                                  00262400
/*                                                                      0026250
// EXEC LNKEDT                                                          0026260
/*                                                                      0026270
* STEP # 3 - DFHMSD TYPE=DSECT                                          00262800
// LIBDEF SL,TO=USRSL2,TEMP                                             0026290
// ASSGN  SYS000,00D                                                    0026300
// EXEC   PROC=$$CMPOUT                                                 0026310
// OPTION SYSPARM='DSECT',DECK,NOLIST                                   0026320
// EXEC   ASSEMBLY,SIZE=256K                                            0026330
   PUNCH  '   CATALS C.DLITMS1'                                         00263400
   COPY   DLITMS1                                                       00263500
   END                                                                  00263600
/*                                                                      0026370
   CLOSE  SYSPCH,SYS000                                                 00263800
// ASSGN  SYS000,00C                                                    0026390
// EXEC   PROC=$$CMPIN                                                  0026400
// EXEC   MAINT,SIZE=AUTO                                               0026410
/*                                                                      0026420
   CLOSE  SYSIPT,SYS000                                                 00264300
/&                                                                      0026440
* $$ EOJ                                                                0026450
