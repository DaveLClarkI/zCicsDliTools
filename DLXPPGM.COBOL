000100 IDENTIFICATION DIVISION.                                         00000100
000200******************************************************************00000200
000300*                                                                *00000300
000400*    IDENTIFICATION DIVISION                                     *00000400
000500*                                                                *00000500
000600******************************************************************00000600
000700 PROGRAM-ID.    DLXPPGM.                                          00000700
000800 AUTHOR.        DAVE L CLARK.                                     00000800
000900 DATE-WRITTEN.  MARCH 1985.                                       00000900
001000 DATE-COMPILED.                                                   00001000
001100 INSTALLATION.  CLARKE DIVISION - COOPER INDUSTRIES.              00001100
001200 SECURITY.      NONE.                                             00001200
001300 REMARKS.       PRINTER PROGRAM FOR DLITPGM,                      00001300
001400                TRANID=DLXP.                                      00001400
001500******************************************************************00001500
001600******************************************************************00001600
001700**                                                              **00001700
001800** NARRATIVE:                                                   **00001800
001900**                                                              **00001900
002000**     This application is provided to dump the segments which  **00002000
002100** were retrieved during the execution of the DLITPGM while     **00002100
002200** using the DLIP or DLUP transaction code.  DLITPGM queues the **00002200
002300** PCB in use and the segment i/o area retrieved for each CALL  **00002300
002400** executed during a single test session.  (A test session is   **00002400
002500** delineated by the scheduling and termination of a single     **00002500
002600** PSB.)  When the test session ends, DLITPGM uses the START    **00002600
002700** CICS command to start this program executing on a printer    **00002700
002800** device.  After this program has retrieved and dumped all     **00002800
002900** queued records, it deletes the Temp Storage queue to allow   **00002900
003000** it's reuse.  The DLIP and DLUP transactions can not be used  **00003000
003100** while the assigned queue exists.                             **00003100
003200**                                                              **00003200
003300** FUNCTIONS:                                                   **00003300
003400**                                                              **00003400
003500**     The output from this program is designed to be printed   **00003500
003600** on a 3287 1C/2C printer.  Although not a must, the color     **00003600
003700** reports produced have better visual effect.                  **00003700
003800**                                                              **00003800
003900** INPUT:                                                       **00003900
004000**                                                              **00004000
004100** Interval Control:                                            **00004100
004200**     Interval Control is checked in order to insure that this **00004200
004300** program was started via program control and not by some      **00004300
004400** joker sitting at a display device.                           **00004400
004500**                                                              **00004500
004600** Temp Storage:                                                **00004600
004700**     Temp Storage queue "TSDLIQUE" is browsed from beginning  **00004700
004800** to end in order to satisfy the input requirments of this     **00004800
004900** program.  This queue is built by DLITPGM and deleted by this **00004900
005000** program after all records have been read.                    **00005000
005100**                                                              **00005100
005200** OUTPUT:                                                      **00005200
005300**                                                              **00005300
005400**     Non-BMS printer outputs are used in order to achieve     **00005400
005500** the printed results provided by this program.  The print     **00005500
005600** lines generated contain special characters, in the form of   **00005600
005700** buffer orders, which control the format of all printed       **00005700
005800** results including form-feeds, line-feeds, color-selection,   **00005800
005900** and the end-of-message character.  Line width of 120 is used **00005900
006000** in order to not interfere with the color selection mechanism **00006000
006100** which starts at position 121.                                **00006100
006200**                                                              **00006200
006300******************************************************************00006300
006400******************************************************************00006400
006500 ENVIRONMENT DIVISION.                                            00006500
006600******************************************************************00006600
006700*                                                                *00006700
006800*    ENVIRONMENT DIVISION                                        *00006800
006900*                                                                *00006900
007000******************************************************************00007000
007100 CONFIGURATION SECTION.                                           00007100
007200 DATA DIVISION.                                                   00007200
007300******************************************************************00007300
007400*                                                                *00007400
007500*    DATA DIVISION                                               *00007500
007600*                                                                *00007600
007700******************************************************************00007700
007800 WORKING-STORAGE SECTION.                                         00007800
007900******************************************************************00007900
008000*                                                                *00008000
008100*    WORKING-STORAGE SECTION                                     *00008100
008200*                                                                *00008200
008300******************************************************************00008300
008400 77  FILLER                      PIC X(55)    VALUE               00008400
008500     '***** PRINTER PROGRAM FOR DLITPGM - DAVE L. CLARK *****'.   00008500
008600 77  LINE-COUNT                  PIC 99       VALUE 66.           00008600
008700******************************************************************00008700
008800*    APPLICATION WORK AREAS                                      *00008800
008900******************************************************************00008900
009000 01  VAR-LENGTH                  PIC S9(4)    COMP   VALUE +0256. 00009000
009100 01  VAR-VALUE.                                                   00009100
009200     05  VAR-BYTE                PIC X                            00009200
009300                     OCCURS 256  DEPENDING ON VAR-LENGTH.         00009300
009400 01  ADDR-HOLD.                                                   00009400
009500     05  FILLER                  PIC X(4).                        00009500
009600     05  ADR4-HOLD               PIC X(4).                        00009600
009700******************************************************************00009700
009800*    SUBROUTINE WORK AREAS                                       *00009800
009900******************************************************************00009900
010000 01  WS-HEXDMP.                                                   00010000
010100     05  DEFLEN-HEXDMP           PIC 99       VALUE 32.           00010100
010200     05  MULT-HEXDMP             PIC 99       VALUE ZEROES.       00010200
010300     05  BYTSUB-HEXDMP           PIC 99       VALUE ZEROES.       00010300
010400     05  HEXSUB-HEXDMP           PIC S9(3)    COMP-3 VALUE ZEROES.00010400
010500 01  DECM-HEXDMP.                                                 00010500
010600     05  DEC-HEXDMP              PIC S9(4)    COMP   VALUE ZEROES.00010600
010700 01  HEXX-HEXDMP  REDEFINES  DECM-HEXDMP.                         00010700
010800     05  FILLER                  PIC X.                           00010800
010900     05  HEX-HEXDMP              PIC X.                           00010900
011000 01  INPUT-HEXDMP.                                                00011000
011100     05  BYTI-HEXDMP OCCURS 32   PIC X.                           00011100
011200 01  OUTPT-HEXDMP.                                                00011200
011300     05  BYTO-HEXDMP OCCURS 32   PIC XX.                          00011300
011400 01  HEX-DATA-HEXDMP.                                             00011400
011500     05 FILLER PIC X(32) VALUE '000102030405060708090A0B0C0D0E0F'.00011500
011600     05 FILLER PIC X(32) VALUE '101112131415161718191A1B1C1D1E1F'.00011600
011700     05 FILLER PIC X(32) VALUE '202122232425262728292A2B2C2D2E2F'.00011700
011800     05 FILLER PIC X(32) VALUE '303132333435363738393A3B3C3D3E3F'.00011800
011900     05 FILLER PIC X(32) VALUE '404142434445464748494A4B4C4D4E4F'.00011900
012000     05 FILLER PIC X(32) VALUE '505152535455565758595A5B5C5D5E5F'.00012000
012100     05 FILLER PIC X(32) VALUE '606162636465666768696A6B6C6D6E6F'.00012100
012200     05 FILLER PIC X(32) VALUE '707172737475767778797A7B7C7D7E7F'.00012200
012300     05 FILLER PIC X(32) VALUE '808182838485868788898A8B8C8D8E8F'.00012300
012400     05 FILLER PIC X(32) VALUE '909192939495969798999A9B9C9D9E9F'.00012400
012500     05 FILLER PIC X(32) VALUE 'A0A1A2A3A4A5A6A7A8A9AAABACADAEAF'.00012500
012600     05 FILLER PIC X(32) VALUE 'B0B1B2B3B4B5B6B7B8B9BABBBCBDBEBF'.00012600
012700     05 FILLER PIC X(32) VALUE 'C0C1C2C3C4C5C6C7C8C9CACBCCCDCECF'.00012700
012800     05 FILLER PIC X(32) VALUE 'D0D1D2D3D4D5D6D7D8D9DADBDCDDDEDF'.00012800
012900     05 FILLER PIC X(32) VALUE 'E0E1E2E3E4E5E6E7E8E9EAEBECEDEEEF'.00012900
013000     05 FILLER PIC X(32) VALUE 'F0F1F2F3F4F5F6F7F8F9FAFBFCFDFEFF'.00013000
013100 01  HEX-TBLE-HEXDMP  REDEFINES  HEX-DATA-HEXDMP.                 00013100
013200     05  HEX-VALUE-HEXDMP        PIC XX                           00013200
013300                     OCCURS 256  INDEXED BY TBLES-HEXDMP.         00013300
013400 01  ADR-DATA-HEXDMP.                                             00013400
013500     05  FILLER                  PIC X(9)     VALUE '268435456'.  00013500
013600     05  FILLER                  PIC X(9)     VALUE '016777216'.  00013600
013700     05  FILLER                  PIC X(9)     VALUE '001048576'.  00013700
013800     05  FILLER                  PIC X(9)     VALUE '000065536'.  00013800
013900     05  FILLER                  PIC X(9)     VALUE '000004096'.  00013900
014000     05  FILLER                  PIC X(9)     VALUE '000000256'.  00014000
014100     05  FILLER                  PIC X(9)     VALUE '000000016'.  00014100
014200     05  FILLER                  PIC X(9)     VALUE '000000001'.  00014200
014300 01  ADR-TBLE-HEXDMP  REDEFINES  ADR-DATA-HEXDMP.                 00014300
014400     05  ADR-VALUE-HEXDMP OCCURS 8 PIC 9(9).                      00014400
014500 01  NONPRINTABLE-HEXDMP         PIC X(65)    VALUE ' ú	Üóçé00014500
014600-        'ùÖáíèÄÅÇÉÑ
àâäãåêëìîïñòôöõûü'.  00014600
014700 01  EXTRACT-HEXDMP.                                              00014700
014800     05  XLEFT-HEXDMP.                                            00014800
014900         10  WRD1-HEXDMP         PIC X(8).                        00014900
015000         10  WRD2-HEXDMP         PIC X(8).                        00015000
015100         10  WRD3-HEXDMP         PIC X(8).                        00015100
015200         10  WRD4-HEXDMP         PIC X(8).                        00015200
015300     05  XRIGHT-HEXDMP.                                           00015300
015400         10  WRD5-HEXDMP         PIC X(8).                        00015400
015500         10  WRD6-HEXDMP         PIC X(8).                        00015500
015600         10  WRD7-HEXDMP         PIC X(8).                        00015600
015700         10  WRD8-HEXDMP         PIC X(8).                        00015700
015800 01  DATA-HEXDMP.                                                 00015800
015900     05  ADDR-HEXDMP             PIC X(8).                        00015900
016000     05  FILLER                  PIC XXXXX.                       00016000
016100     05  DLEFT-HEXDMP.                                            00016100
016200         10  WRD1-HEXDMP         PIC X(8).                        00016200
016300         10  FILLER              PIC XX.                          00016300
016400         10  WRD2-HEXDMP         PIC X(8).                        00016400
016500         10  FILLER              PIC XX.                          00016500
016600         10  WRD3-HEXDMP         PIC X(8).                        00016600
016700         10  FILLER              PIC XX.                          00016700
016800         10  WRD4-HEXDMP         PIC X(8).                        00016800
016900     05  FILLER                  PIC XXXX.                        00016900
017000     05  DRIGHT-HEXDMP.                                           00017000
017100         10  WRD5-HEXDMP         PIC X(8).                        00017100
017200         10  FILLER              PIC XX.                          00017200
017300         10  WRD6-HEXDMP         PIC X(8).                        00017300
017400         10  FILLER              PIC XX.                          00017400
017500         10  WRD7-HEXDMP         PIC X(8).                        00017500
017600         10  FILLER              PIC XX.                          00017600
017700         10  WRD8-HEXDMP         PIC X(8).                        00017700
017800     05  FILLER                  PIC XXXXX.                       00017800
017900     05  AST1-HEXDMP             PIC X.                           00017900
018000     05  CHAR-HEXDMP             PIC X(32).                       00018000
018100     05  AST2-HEXDMP             PIC X.                           00018100
018200 01  USER-HEXDMP.                                                 00018200
018300     05  RQC-HEXDMP              PIC 99       VALUE ZEROES.       00018300
018400         88  NOTRANSLATE-NOSUPPRESS-HEXDMP      VALUE 00.         00018400
018500         88  SUPPRESS-BEYOND-LENGTH-HEXDMP      VALUE 01.         00018500
018600         88  TRANSLATE-NONPRINTABLE-HEXDMP      VALUE 10.         00018600
018700         88  TRANSLATE-AND-SUPPRESS-HEXDMP      VALUE 11.         00018700
018800     05  LEN-HEXDMP              PIC 99       VALUE ZEROES.       00018800
018900     05  INP-HEXDMP              PIC X(32)    VALUE SPACES.       00018900
019000     05  OFF-HEXDMP              PIC S9(11)   COMP-3 VALUE ZEROES.00019000
019100     05  OUT-HEXDMP              PIC X(132)   VALUE SPACES.       00019100
019200     05  RTC-HEXDMP              PIC XX       VALUE SPACES.       00019200
019300         88  COMPLETED-NORM-HEXDMP              VALUE '00'.       00019300
019400         88  INVALID-REQUST-HEXDMP              VALUE '01'.       00019400
019500         88  INVALID-LENGTH-HEXDMP              VALUE '02'.       00019500
019600         88  INVALID-OFFSET-HEXDMP              VALUE '03'.       00019600
019700*                                                                 00019700
019800 01  WS-STEDIT.                                                   00019800
019900     05  OCC2-STEDIT             PIC 99       VALUE 90.           00019900
020000     05  OCC1-STEDIT             PIC 9(4)     VALUE 2560.         00020000
020100     05  OCC3-STEDIT             PIC 9(4)     VALUE 2560.         00020100
020200     05  SUB-STEDIT              PIC 9(4)     VALUE ZEROES.       00020200
020300 01  STRI-STEDIT.                                                 00020300
020400     05  STR0-STEDIT.                                             00020400
020500         10  BYT0-STEDIT         PIC X                            00020500
020600                     OCCURS 90   DEPENDING ON OCC2-STEDIT.        00020600
020700 01  STRA-STEDIT.                                                 00020700
020800     05  STR1-STEDIT.                                             00020800
020900         10  BYT1-STEDIT         PIC X                            00020900
021000                OCCURS 0 TO 2560 DEPENDING ON OCC1-STEDIT.        00021000
021100     05  STR2-STEDIT.                                             00021100
021200         10  BYT2-STEDIT         PIC X                            00021200
021300                     OCCURS 90   DEPENDING ON OCC2-STEDIT.        00021300
021400     05  STR3-STEDIT.                                             00021400
021500         10  BYT3-STEDIT         PIC X                            00021500
021600                OCCURS 0 TO 2560 DEPENDING ON OCC3-STEDIT.        00021600
021700 01  STRB-STEDIT.                                                 00021700
021800     05  STR4-STEDIT.                                             00021800
021900         10  BYT4-STEDIT         PIC X                            00021900
022000                OCCURS 0 TO 2560 DEPENDING ON OCC1-STEDIT.        00022000
022100     05  STR5-STEDIT.                                             00022100
022200         10  BYT5-STEDIT         PIC X                            00022200
022300                OCCURS 0 TO 2560 DEPENDING ON OCC3-STEDIT.        00022300
022400 01  STRC-STEDIT.                                                 00022400
022500     05  STR6-STEDIT.                                             00022500
022600         10  BYT6-STEDIT         PIC X                            00022600
022700                     OCCURS 90   DEPENDING ON OCC2-STEDIT.        00022700
022800     05  STR7-STEDIT.                                             00022800
022900         10  BYT7-STEDIT         PIC X                            00022900
023000                OCCURS 0 TO 2560 DEPENDING ON OCC3-STEDIT.        00023000
023100 01  USER-STEDIT.                                                 00023100
023200     05  RQC-STEDIT              PIC 99       VALUE ZEROES.       00023200
023300         88  COMPARE-STEDIT                     VALUE 01.         00023300
023400         88  INSERT-STEDIT                      VALUE 02.         00023400
023500         88  OVERLAY-STEDIT                     VALUE 03.         00023500
023600         88  EXTRACT-STEDIT                     VALUE 04.         00023600
023700         88  ERASE-STEDIT                       VALUE 05.         00023700
023800         88  DELETE-STEDIT                      VALUE 06.         00023800
023900         88  SEARCH-AND-COMPARE-STEDIT          VALUE 07.         00023900
024000     05  BYT-STEDIT              PIC 9(4)     VALUE ZEROES.       00024000
024100     05  LEN-STEDIT              PIC 99       VALUE ZEROES.       00024100
024200     05  INP-STEDIT.                                              00024200
024300         10  INB-STEDIT          PIC X        VALUE SPACES.       00024300
024400         10  FILLER              PIC X(89)    VALUE SPACES.       00024400
024500     05  FLD-STEDIT              PIC X(2560)  VALUE SPACES.       00024500
024600     05  RTC-STEDIT              PIC XX       VALUE SPACES.       00024600
024700         88  COMPLETED-STEDIT                   VALUE '00'.       00024700
024800         88  INVA-REQU-STEDIT                   VALUE '01'.       00024800
024900         88  INVA-SBYT-STEDIT                   VALUE '02'.       00024900
025000         88  INVA-LENG-STEDIT                   VALUE '03'.       00025000
025100         88  STRG-NOTF-STEDIT                   VALUE '88'.       00025100
025200         88  STRG-WASF-STEDIT                   VALUE '99'.       00025200
025300******************************************************************00025300
025400*    INTERVAL CONTROL CONTROL & I/O AREAS                        *00025400
025500******************************************************************00025500
025600 01  INTERVAL-CTL-LEN            PIC S9(4)    COMP   VALUE +0008. 00025600
025700 01  INTERVAL-CONTROL.                                            00025700
025800     05  PRINT-TRAN              PIC X(4)     VALUE SPACES.       00025800
025900     05  PRINT-TASK              PIC S9(7)    COMP-3 VALUE ZEROES.00025900
026000******************************************************************00026000
026100*    TEMP STORAGE CONTROL AREAS                                  *00026100
026200******************************************************************00026200
026300 01  TSDLIQUE.                                                    00026300
026400     05  QUEUE-TRAN              PIC X(4)     VALUE SPACES.       00026400
026500     05  QUEUE-TASK              PIC S9(7)    COMP-3 VALUE ZEROES.00026500
026600 01  TSRECLEN                    PIC S9(4)    COMP   VALUE +0008. 00026600
026700 01  TSPCBREC.                                                    00026700
026800     05  DBD-NAME                PIC X(8).                        00026800
026900     05  LVL-NUMB                PIC XX.                          00026900
027000     05  RET-CODE                PIC XX.                          00027000
027100     05  FNC-CODE                PIC X(4).                        00027100
027200     05  FILLER                  PIC S9(8)    COMP.               00027200
027300     05  SEG-NAME                PIC X(8).                        00027300
027400     05  KFB-LENG                PIC S9(8)    COMP.               00027400
027500     05  SEN-SEGM                PIC S9(8)    COMP.               00027500
027600     05  KFB-AREA.                                                00027600
027700         10  FILLER              PIC X                            00027700
027800                     OCCURS 256  DEPENDING ON KFB-LENG.           00027800
027900 01  TSSEGREC.                                                    00027900
028000     05  FILLER                  PIC X                            00028000
028100                     OCCURS 4000 DEPENDING ON TSRECLEN.           00028100
028200******************************************************************00028200
028300*    DIRECT TERMINAL CONTROL & I/O AREAS                         *00028300
028400******************************************************************00028400
028500************* DUMP HEADER STRING CONTROL & I/O AREA **************00028500
028600 01  DMP-H-LEN                   PIC S9(4)    COMP   VALUE +0128. 00028600
028700 01  DUMP-HEADER.                                                 00028700
028800     05  FILLER                  PIC XX       VALUE 'H'.         00028800
028900     05  FILLER                  PIC X(8)     VALUE 'DLXPPGM '.   00028900
029000     05  FILLER                  PIC X(27)    VALUE SPACES.       00029000
029100     05  FILLER                  PIC XX       VALUE ' '.         00029100
029200     05  FILLER                  PIC X(46)    VALUE               00029200
029300         'SEGMENT RETRIEVALS DUMP FROM DLITPGM EXECUTION'.        00029300
029400     05  FILLER                  PIC X(27)    VALUE SPACES.       00029400
029500     05  FILLER                  PIC XX       VALUE '0'.         00029500
029600     05  FILLER                  PIC X(4)     VALUE 'PAGE'.       00029600
029700     05  FILLER                  PIC XX       VALUE 'H'.         00029700
029800     05  PAGENO-DUMP             PIC 9999     VALUE ZEROES.       00029800
029900     05  FILLER                  PIC XXXX     VALUE 'ÖÖÖ'.       00029900
030000************* DUMP TITTLE STRING CONTROL & I/O AREA **************00030000
030100 01  DMP-T-LEN                   PIC S9(4)    COMP   VALUE +0106. 00030100
030200 01  DUMP-TITTLE.                                                 00030200
030300     05  FILLER                  PIC XX       VALUE ' '.         00030300
030400     05  FILLER                  PIC X(41)    VALUE               00030400
030500         'Concatinated key & contents for Segment -'.             00030500
030600     05  FILLER                  PIC XX       VALUE 'H'.         00030600
030700     05  SEGNAM-DUMP             PIC X(8)     VALUE SPACES.       00030700
030800     05  FILLER                  PIC XX       VALUE ' '.         00030800
030900     05  FILLER                  PIC X(10)    VALUE               00030900
031000         ', in DBD -'.                                            00031000
031100     05  FILLER                  PIC XX       VALUE 'H'.         00031100
031200     05  DBDNAM-DUMP             PIC X(8)     VALUE SPACES.       00031200
031300     05  FILLER                  PIC XX       VALUE ' '.         00031300
031400     05  FILLER                  PIC X(18)    VALUE               00031400
031500         ', after Function -'.                                    00031500
031600     05  FILLER                  PIC XX       VALUE 'H'.         00031600
031700     05  FNCCDE-DUMP             PIC X(4)     VALUE SPACES.       00031700
031800     05  FILLER                  PIC XX       VALUE ' '.         00031800
031900     05  FILLER                  PIC X        VALUE ':'.          00031900
032000     05  FILLER                  PIC XX       VALUE 'Ö'.         00032000
032100************* DUMP OUTPUT STRING CONTROL & I/O AREA **************00032100
032200 01  DMP-O-LEN                   PIC S9(4)    COMP   VALUE +0127. 00032200
032300 01  DUMP-OUTPUT.                                                 00032300
032400     05  FILLER                  PIC XX       VALUE 'H'.         00032400
032500     05  FILLER                  PIC X        VALUE '0'.          00032500
032600     05  HEXOFF-DUMP             PIC X(4)     VALUE ZEROES.       00032600
032700     05  FILLER                  PIC XX       VALUE SPACES.       00032700
032800     05  FILLER                  PIC XX       VALUE '0'.         00032800
032900     05  LEFT-DUMP.                                               00032900
033000         10  WRD1-HEXDMP         PIC X(8)     VALUE SPACES.       00033000
033100         10  FILLER              PIC X        VALUE SPACE.        00033100
033200         10  WRD2-HEXDMP         PIC X(8)     VALUE SPACES.       00033200
033300         10  FILLER              PIC X        VALUE SPACE.        00033300
033400         10  WRD3-HEXDMP         PIC X(8)     VALUE SPACES.       00033400
033500         10  FILLER              PIC X        VALUE SPACE.        00033500
033600         10  WRD4-HEXDMP         PIC X(8)     VALUE SPACES.       00033600
033700     05  FILLER                  PIC XX       VALUE SPACES.       00033700
033800     05  RIGHT-DUMP.                                              00033800
033900         10  WRD5-HEXDMP         PIC X(8)     VALUE SPACES.       00033900
034000         10  FILLER              PIC X        VALUE SPACE.        00034000
034100         10  WRD6-HEXDMP         PIC X(8)     VALUE SPACES.       00034100
034200         10  FILLER              PIC X        VALUE SPACE.        00034200
034300         10  WRD7-HEXDMP         PIC X(8)     VALUE SPACES.       00034300
034400         10  FILLER              PIC X        VALUE SPACE.        00034400
034500         10  WRD8-HEXDMP         PIC X(8)     VALUE SPACES.       00034500
034600     05  FILLER                  PIC XX       VALUE SPACES.       00034600
034700     05  FILLER                  PIC XX       VALUE 'H'.         00034700
034800     05  FILLER                  PIC X        VALUE '*'.          00034800
034900     05  FILLER                  PIC XX       VALUE '8'.         00034900
035000     05  CHDSPL-DUMP             PIC X(32)    VALUE SPACES.       00035000
035100     05  FILLER                  PIC XX       VALUE 'H'.         00035100
035200     05  FILLER                  PIC X        VALUE '*'.          00035200
035300     05  FILLER                  PIC XX       VALUE 'Ö'.         00035300
035400************* EJECT FORMS STRING CONTROL & I/O AREA **************00035400
035500 01  EJECT-LEN                   PIC S9(4)    COMP   VALUE +0002. 00035500
035600 01  EJECT-FORMS                 PIC XX       VALUE ''.         00035600
035700************* SPACE LINES STRING CONTROL & I/O AREA **************00035700
035800 01  SPACE-1-LEN                 PIC S9(4)    COMP   VALUE +0002. 00035800
035900 01  SPACE-1-LINES               PIC XX       VALUE 'Ö'.         00035900
036000 01  SPACE-2-LEN                 PIC S9(4)    COMP   VALUE +0003. 00036000
036100 01  SPACE-2-LINES               PIC XXX      VALUE 'ÖÖ'.        00036100
036200***************** 3287 WRITE CONTROL CHARACTERS ******************00036200
036300 01  WRTCHARS.                                                    00036300
036400     05  WRTNLALM  PIC X  VALUE '<'.                              00036400
036500*                                     X'4C'=PRINT  NLEOM  ALARM   00036500
036600     05  WRT40ALM  PIC X  VALUE '*'.                              00036600
036700*                                     X'5C'=PRINT  L40    ALARM   00036700
036800     05  WRT64ALM  PIC X  VALUE '%'.                              00036800
036900*                                     X'6C'=PRINT  L64    ALARM   00036900
037000     05  WRT80ALM  PIC X  VALUE '@'.                              00037000
037100*                                     X'7C'=PRINT  L80    ALARM   00037100
037200     05  WRTNLEOM  PIC X  VALUE 'H'.                              00037200
037300*                                     X'C8'=PRINT  NLEOM          00037300
037400     05  WRT40EOM  PIC X  VALUE 'Q'.                              00037400
037500*                                     X'D8'=PRINT  L40            00037500
037600     05  WRT64EOM  PIC X  VALUE 'Y'.                              00037600
037700*                                     X'E8'=PRINT  L64            00037700
037800     05  WRT80EOM  PIC X  VALUE '8'.                              00037800
037900*                                     X'F8'=PRINT  L80            00037900
038000******************* 3287 PRINTER BUFFER ORDERS *******************00038000
038100 01  PRTORDER.                                                    00038100
038200     05  PRTFRMFD  PIC X  VALUE ''.                              00038200
038300*                                     X'0C'=FORM FEED             00038300
038400     05  PRTNEWLN  PIC X  VALUE 'Ö'.                              00038400
038500*                                     X'15'=NEW LINE              00038500
038600     05  PRTENDOM  PIC X  VALUE ''.                              00038600
038700*                                     X'19'=END OF MESSAGE        00038700
038800     05  PRTSETCL  PIC X  VALUE ''.                              00038800
038900*                                     X'1D'=SET COLOR             00038900
039000*************** 3287 PRINTER ATTRIBUTE CHARACTERS ****BASE=BLACK**00039000
039100 01  ATRCHARS.                                                    00039100
039200     05  ATRCLBLK  PIC X  VALUE ' '.                              00039200
039300*                                     COLOR=BLACK                 00039300
039400     05  ATRCLRED  PIC X  VALUE 'H'.                              00039400
039500*                                     COLOR=RED                   00039500
039600     05  ATRCLBLU  PIC X  VALUE '0'.                              00039600
039700*                                     COLOR=BLUE                  00039700
039800     05  ATRCLGRN  PIC X  VALUE '8'.                              00039800
039900*                                     COLOR=GREEN                 00039900
040000******************************************************************00040000
040100*    EXECUTE INTERFACE VARIABLES                                 *00040100
040200******************************************************************00040200
040300 PROCEDURE DIVISION.                                              00040300
040400******************************************************************00040400
040500*                                                                *00040500
040600*    PROCEDURE DIVISION                                          *00040600
040700*                                                                *00040700
040800******************************************************************00040800
040900     EXEC CICS HANDLE CONDITION                                   00040900
041000               ITEMERR(Z00-END-OF-PROGRAM)                        00041000
041100               END-EXEC.                                          00041100
041200*                                                                 00041200
041300     EXEC CICS RETRIEVE                                           00041300
041400               INTO(INTERVAL-CONTROL)                             00041400
041500               LENGTH(INTERVAL-CTL-LEN)                           00041500
041600               END-EXEC.                                          00041600
041700*                                                                 00041700
041800     MOVE  PRINT-TRAN  TO QUEUE-TRAN.                             00041800
041900     MOVE  PRINT-TASK  TO QUEUE-TASK.                             00041900
042000*                                                                 00042000
042100     EXEC CICS READQ TS                                           00042100
042200               QUEUE(TSDLIQUE)                                    00042200
042300               NEXT                                               00042300
042400               INTO(TSDLIQUE)                                     00042400
042500               LENGTH(TSRECLEN)                                   00042500
042600               END-EXEC.                                          00042600
042700******************************************************************00042700
042800*    DUMP LOOP                                                   *00042800
042900******************************************************************00042900
043000 A00-DUMP-LOOP.                                                   00043000
043100     MOVE    +0292    TO TSRECLEN.                                00043100
043200     EXEC CICS READQ TS                                           00043200
043300               QUEUE(TSDLIQUE)                                    00043300
043400               NEXT                                               00043400
043500               INTO(TSPCBREC)                                     00043500
043600               LENGTH(TSRECLEN)                                   00043600
043700               END-EXEC.                                          00043700
043800*                                                                 00043800
043900     MOVE    +4000    TO TSRECLEN.                                00043900
044000     EXEC CICS READQ TS                                           00044000
044100               QUEUE(TSDLIQUE)                                    00044100
044200               NEXT                                               00044200
044300               INTO(TSSEGREC)                                     00044300
044400               LENGTH(TSRECLEN)                                   00044400
044500               END-EXEC.                                          00044500
044600*                                                                 00044600
044700     IF LINE-COUNT > 55                                           00044700
044800         PERFORM P00-PRINT-HEADER THRU P01-HEADER-EXIT.           00044800
044900*                                                                 00044900
045000     MOVE   SEG-NAME   TO SEGNAM-DUMP.                            00045000
045100     MOVE   DBD-NAME   TO DBDNAM-DUMP.                            00045100
045200     MOVE   FNC-CODE   TO FNCCDE-DUMP.                            00045200
045300     EXEC CICS SEND                                               00045300
045400               FROM(DUMP-TITTLE)                                  00045400
045500               LENGTH(DMP-T-LEN)                                  00045500
045600               CTLCHAR(WRTNLEOM)                                  00045600
045700               ERASE                                              00045700
045800               END-EXEC.                                          00045800
045900     ADD       1       TO LINE-COUNT.                             00045900
046000*                                                                 00046000
046100     MOVE      04      TO RQC-STEDIT.                             00046100
046200     MOVE      01      TO BYT-STEDIT.                             00046200
046300     MOVE      00      TO LEN-STEDIT.                             00046300
046400     MOVE   KFB-AREA   TO FLD-STEDIT.                             00046400
046500     MOVE      11      TO RQC-HEXDMP.                             00046500
046600*                                                                 00046600
046700 B00-DUMP-KEY-FEED-BACK-AREA.                                     00046700
046800     IF (BYT-STEDIT + LEN-STEDIT) > KFB-LENG                      00046800
046900         GO TO C00-SPACE-UP-1.                                    00046900
047000     COMPUTE BYT-STEDIT = BYT-STEDIT + LEN-STEDIT.                00047000
047100     IF (BYT-STEDIT + 31) > KFB-LENG                              00047100
047200         COMPUTE LEN-STEDIT = (KFB-LENG - BYT-STEDIT) + 1         00047200
047300     ELSE                                                         00047300
047400         MOVE    32    TO LEN-STEDIT.                             00047400
047500     PERFORM PROC-STEDIT THRU EXIT-STEDIT.                        00047500
047600     MOVE  LEN-STEDIT  TO LEN-HEXDMP.                             00047600
047700     MOVE  INP-STEDIT  TO INP-HEXDMP.                             00047700
047800     COMPUTE OFF-HEXDMP = BYT-STEDIT - 1.                         00047800
047900     PERFORM PROC-HEXDMP THRU EXIT-HEXDMP.                        00047900
048000     MOVE ADDR-HEXDMP  TO ADDR-HOLD.                              00048000
048100     MOVE  ADR4-HOLD   TO HEXOFF-DUMP.                            00048100
048200     MOVE CORRESPONDING XLEFT-HEXDMP TO LEFT-DUMP.                00048200
048300     MOVE CORRESPONDING XRIGHT-HEXDMP TO RIGHT-DUMP.              00048300
048400     MOVE CHAR-HEXDMP  TO CHDSPL-DUMP.                            00048400
048500     EXEC CICS SEND                                               00048500
048600               FROM(DUMP-OUTPUT)                                  00048600
048700               LENGTH(DMP-O-LEN)                                  00048700
048800               CTLCHAR(WRTNLEOM)                                  00048800
048900               ERASE                                              00048900
049000               END-EXEC.                                          00049000
049100     ADD       1       TO LINE-COUNT.                             00049100
049200     GO TO B00-DUMP-KEY-FEED-BACK-AREA.                           00049200
049300*                                                                 00049300
049400 C00-SPACE-UP-1.                                                  00049400
049500     EXEC CICS SEND                                               00049500
049600               FROM(SPACE-1-LINES)                                00049600
049700               LENGTH(SPACE-1-LEN)                                00049700
049800               CTLCHAR(WRTNLEOM)                                  00049800
049900               ERASE                                              00049900
050000               END-EXEC.                                          00050000
050100     ADD       1       TO LINE-COUNT.                             00050100
050200*                                                                 00050200
050300     MOVE      04      TO RQC-STEDIT.                             00050300
050400     MOVE      01      TO BYT-STEDIT.                             00050400
050500     MOVE      00      TO LEN-STEDIT.                             00050500
050600     MOVE   TSSEGREC   TO FLD-STEDIT.                             00050600
050700     MOVE      11      TO RQC-HEXDMP.                             00050700
050800*                                                                 00050800
050900 D00-DUMP-SEGMENT-IO-AREA.                                        00050900
051000     IF (BYT-STEDIT + LEN-STEDIT) > TSRECLEN                      00051000
051100         GO TO E00-SPACE-UP-2.                                    00051100
051200     COMPUTE BYT-STEDIT = BYT-STEDIT + LEN-STEDIT.                00051200
051300     IF (BYT-STEDIT + 31) > TSRECLEN                              00051300
051400         COMPUTE LEN-STEDIT = (TSRECLEN - BYT-STEDIT) + 1         00051400
051500     ELSE                                                         00051500
051600         MOVE    32    TO LEN-STEDIT.                             00051600
051700     PERFORM PROC-STEDIT THRU EXIT-STEDIT.                        00051700
051800     MOVE  LEN-STEDIT  TO LEN-HEXDMP.                             00051800
051900     MOVE  INP-STEDIT  TO INP-HEXDMP.                             00051900
052000     COMPUTE OFF-HEXDMP = BYT-STEDIT - 1.                         00052000
052100     PERFORM PROC-HEXDMP THRU EXIT-HEXDMP.                        00052100
052200     MOVE ADDR-HEXDMP  TO ADDR-HOLD.                              00052200
052300     MOVE  ADR4-HOLD   TO HEXOFF-DUMP.                            00052300
052400     MOVE CORRESPONDING XLEFT-HEXDMP TO LEFT-DUMP.                00052400
052500     MOVE CORRESPONDING XRIGHT-HEXDMP TO RIGHT-DUMP.              00052500
052600     MOVE CHAR-HEXDMP  TO CHDSPL-DUMP.                            00052600
052700     EXEC CICS SEND                                               00052700
052800               FROM(DUMP-OUTPUT)                                  00052800
052900               LENGTH(DMP-O-LEN)                                  00052900
053000               CTLCHAR(WRTNLEOM)                                  00053000
053100               ERASE                                              00053100
053200               END-EXEC.                                          00053200
053300     ADD       1       TO LINE-COUNT.                             00053300
053400     IF LINE-COUNT > 62                                           00053400
053500         PERFORM P00-PRINT-HEADER THRU P01-HEADER-EXIT.           00053500
053600     GO TO D00-DUMP-SEGMENT-IO-AREA.                              00053600
053700*                                                                 00053700
053800 E00-SPACE-UP-2.                                                  00053800
053900     EXEC CICS SEND                                               00053900
054000               FROM(SPACE-2-LINES)                                00054000
054100               LENGTH(SPACE-2-LEN)                                00054100
054200               CTLCHAR(WRTNLEOM)                                  00054200
054300               ERASE                                              00054300
054400               END-EXEC.                                          00054400
054500     ADD       2       TO LINE-COUNT.                             00054500
054600*                                                                 00054600
054700     GO TO A00-DUMP-LOOP.                                         00054700
054800******************************************************************00054800
054900*    PERFORMED ROUTINES FOLLOW                                   *00054900
055000******************************************************************00055000
055100 P00-PRINT-HEADER.                                                00055100
055200     EXEC CICS SEND                                               00055200
055300               FROM(EJECT-FORMS)                                  00055300
055400               LENGTH(EJECT-LEN)                                  00055400
055500               CTLCHAR(WRTNLEOM)                                  00055500
055600               ERASE                                              00055600
055700               END-EXEC.                                          00055700
055800     ADD       1       TO PAGENO-DUMP.                            00055800
055900     EXEC CICS SEND                                               00055900
056000               FROM(DUMP-HEADER)                                  00056000
056100               LENGTH(DMP-H-LEN)                                  00056100
056200               CTLCHAR(WRTNLEOM)                                  00056200
056300               ERASE                                              00056300
056400               END-EXEC.                                          00056400
056500     MOVE      6       TO LINE-COUNT.                             00056500
056600 P01-HEADER-EXIT.                                                 00056600
056700     EXIT.                                                        00056700
056800******************************************************************00056800
056900*    DAVE'S SUBROUTINES                                          *00056900
057000******************************************************************00057000
057100 PROC-HEXDMP.                                                     00057100
057200     IF RQC-HEXDMP NOT = 00 AND 01 AND 10 AND 11                  00057200
057300         MOVE   '01'   TO RTC-HEXDMP                              00057300
057400         GO TO EXIT-HEXDMP.                                       00057400
057500     IF LEN-HEXDMP < 01 OR > 32                                   00057500
057600         MOVE   '02'   TO RTC-HEXDMP                              00057600
057700         GO TO EXIT-HEXDMP.                                       00057700
057800     IF OFF-HEXDMP > 4581298448                                   00057800
057900         MOVE   '03'   TO RTC-HEXDMP                              00057900
058000         GO TO EXIT-HEXDMP.                                       00058000
058100     MOVE     '00'     TO RTC-HEXDMP.                             00058100
058200     MOVE    SPACES    TO DATA-HEXDMP.                            00058200
058300     MOVE     '*'      TO AST1-HEXDMP AST2-HEXDMP.                00058300
058400*                                                                 00058400
058500     MOVE    SPACES    TO INPUT-HEXDMP.                           00058500
058600     PERFORM ADDRESS-HEXDMP THRU ADRESS-HEXDMP                    00058600
058700         VARYING BYTSUB-HEXDMP FROM 1 BY 1                        00058700
058800           UNTIL BYTSUB-HEXDMP > 8                                00058800
058900             OR  RTC-HEXDMP NOT = '00'.                           00058900
059000     IF RTC-HEXDMP NOT = '00'                                     00059000
059100         GO TO EXIT-HEXDMP.                                       00059100
059200     MOVE INPUT-HEXDMP TO ADDR-HEXDMP.                            00059200
059300*                                                                 00059300
059400     MOVE  INP-HEXDMP  TO INPUT-HEXDMP.                           00059400
059500     MOVE    SPACES    TO OUTPT-HEXDMP.                           00059500
059600     PERFORM CONVERT-HEXDMP THRU CONVRT-HEXDMP                    00059600
059700         VARYING BYTSUB-HEXDMP FROM 1 BY 1                        00059700
059800           UNTIL BYTSUB-HEXDMP > 32.                              00059800
059900     MOVE OUTPT-HEXDMP TO EXTRACT-HEXDMP.                         00059900
060000     MOVE CORRESPONDING XLEFT-HEXDMP TO DLEFT-HEXDMP.             00060000
060100     MOVE CORRESPONDING XRIGHT-HEXDMP TO DRIGHT-HEXDMP.           00060100
060200*                                                                 00060200
060300     MOVE INPUT-HEXDMP TO CHAR-HEXDMP.                            00060300
060400     IF RQC-HEXDMP = '10' OR '11'                                 00060400
060500         TRANSFORM CHAR-HEXDMP FROM NONPRINTABLE-HEXDMP TO '.'.   00060500
060600     MOVE DATA-HEXDMP  TO OUT-HEXDMP.                             00060600
060700     GO TO EXIT-HEXDMP.                                           00060700
060800*                                                                 00060800
060900 CONVERT-HEXDMP.                                                  00060900
061000     IF (RQC-HEXDMP = '01' OR '11') AND BYTSUB-HEXDMP > LEN-HEXDMP00061000
061100         MOVE  SPACE   TO BYTI-HEXDMP (BYTSUB-HEXDMP)             00061100
061200         MOVE '  ' TO BYTO-HEXDMP (BYTSUB-HEXDMP)                 00061200
061300         GO TO CONVRT-HEXDMP.                                     00061300
061400     MOVE BYTI-HEXDMP (BYTSUB-HEXDMP) TO HEX-HEXDMP.              00061400
061500     ADD 1 DEC-HEXDMP GIVING HEXSUB-HEXDMP.                       00061500
061600     MOVE HEX-VALUE-HEXDMP (HEXSUB-HEXDMP)                        00061600
061700                                   TO BYTO-HEXDMP (BYTSUB-HEXDMP).00061700
061800 CONVRT-HEXDMP.                                                   00061800
061900     EXIT.                                                        00061900
062000*                                                                 00062000
062100 ADDRESS-HEXDMP.                                                  00062100
062200     DIVIDE OFF-HEXDMP BY ADR-VALUE-HEXDMP (BYTSUB-HEXDMP)        00062200
062300                          GIVING MULT-HEXDMP REMAINDER OFF-HEXDMP.00062300
062400     IF MULT-HEXDMP > 15                                          00062400
062500         MOVE   '03'   TO RTC-HEXDMP                              00062500
062600         GO TO ADRESS-HEXDMP.                                     00062600
062700     IF MULT-HEXDMP = 00  MOVE '0' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00062700
062800     IF MULT-HEXDMP = 01  MOVE '1' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00062800
062900     IF MULT-HEXDMP = 02  MOVE '2' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00062900
063000     IF MULT-HEXDMP = 03  MOVE '3' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063000
063100     IF MULT-HEXDMP = 04  MOVE '4' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063100
063200     IF MULT-HEXDMP = 05  MOVE '5' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063200
063300     IF MULT-HEXDMP = 06  MOVE '6' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063300
063400     IF MULT-HEXDMP = 07  MOVE '7' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063400
063500     IF MULT-HEXDMP = 08  MOVE '8' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063500
063600     IF MULT-HEXDMP = 09  MOVE '9' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063600
063700     IF MULT-HEXDMP = 10  MOVE 'A' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063700
063800     IF MULT-HEXDMP = 11  MOVE 'B' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063800
063900     IF MULT-HEXDMP = 12  MOVE 'C' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00063900
064000     IF MULT-HEXDMP = 13  MOVE 'D' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00064000
064100     IF MULT-HEXDMP = 14  MOVE 'E' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00064100
064200     IF MULT-HEXDMP = 15  MOVE 'F' TO BYTI-HEXDMP (BYTSUB-HEXDMP).00064200
064300 ADRESS-HEXDMP.                                                   00064300
064400     EXIT.                                                        00064400
064500 EXIT-HEXDMP.                                                     00064500
064600     MOVE DEFLEN-HEXDMP TO LEN-HEXDMP.                            00064600
064700*                                                                *00064700
064800 PROC-STEDIT.                                                     00064800
064900     IF LEN-STEDIT < 1 OR > 90                                    00064900
065000         MOVE   '03'   TO RTC-STEDIT                              00065000
065100         GO TO EXIT-STEDIT.                                       00065100
065200     IF BYT-STEDIT > 2560                                         00065200
065300         MOVE   '02'   TO RTC-STEDIT                              00065300
065400         GO TO EXIT-STEDIT.                                       00065400
065500     IF (BYT-STEDIT + LEN-STEDIT) > 2561                          00065500
065600         MOVE   '03'   TO RTC-STEDIT                              00065600
065700         GO TO EXIT-STEDIT.                                       00065700
065800     MOVE     '00'     TO RTC-STEDIT.                             00065800
065900     MOVE  LEN-STEDIT  TO OCC2-STEDIT.                            00065900
066000     MOVE  INP-STEDIT  TO STRI-STEDIT.                            00066000
066100     IF RQC-STEDIT = 07                                           00066100
066200         MOVE BYT-STEDIT TO SUB-STEDIT                            00066200
066300         GO TO COMPARE-LOOP-STEDIT.                               00066300
066400     IF BYT-STEDIT = ZEROES                                       00066400
066500         MOVE   '02'   TO RTC-STEDIT                              00066500
066600         GO TO EXIT-STEDIT.                                       00066600
066700     COMPUTE OCC1-STEDIT = BYT-STEDIT - 1.                        00066700
066800     COMPUTE OCC3-STEDIT = 2560 - (OCC1-STEDIT + OCC2-STEDIT).    00066800
066900     IF OCC3-STEDIT IS NEGATIVE                                   00066900
067000         MOVE  ZEROES  TO OCC3-STEDIT.                            00067000
067100     MOVE  FLD-STEDIT  TO STRA-STEDIT.                            00067100
067200     GO TO  COMP-STRING-STEDIT  ISRT-STRING-STEDIT                00067200
067300            OVRL-STRING-STEDIT  EXTR-STRING-STEDIT                00067300
067400            ERAS-STRING-STEDIT  DLET-STRING-STEDIT                00067400
067500         DEPENDING ON RQC-STEDIT.                                 00067500
067600     MOVE     '01'     TO RTC-STEDIT.                             00067600
067700     GO TO EXIT-STEDIT.                                           00067700
067800 DLET-STRING-STEDIT.                                              00067800
067900     MOVE STR1-STEDIT  TO STR4-STEDIT.                            00067900
068000     MOVE STR3-STEDIT  TO STR5-STEDIT.                            00068000
068100     MOVE STRB-STEDIT  TO FLD-STEDIT.                             00068100
068200     GO TO EXIT-STEDIT.                                           00068200
068300 ERAS-STRING-STEDIT.                                              00068300
068400     MOVE    SPACES    TO STR2-STEDIT.                            00068400
068500     MOVE STRA-STEDIT  TO FLD-STEDIT.                             00068500
068600     GO TO EXIT-STEDIT.                                           00068600
068700 EXTR-STRING-STEDIT.                                              00068700
068800     MOVE STR2-STEDIT  TO STR0-STEDIT.                            00068800
068900     MOVE STR0-STEDIT  TO INP-STEDIT.                             00068900
069000     GO TO EXIT-STEDIT.                                           00069000
069100 OVRL-STRING-STEDIT.                                              00069100
069200     MOVE STRI-STEDIT  TO STR2-STEDIT.                            00069200
069300     MOVE STRA-STEDIT  TO FLD-STEDIT.                             00069300
069400     GO TO EXIT-STEDIT.                                           00069400
069500 ISRT-STRING-STEDIT.                                              00069500
069600     MOVE STR2-STEDIT  TO STR6-STEDIT.                            00069600
069700     MOVE STR3-STEDIT  TO STR7-STEDIT.                            00069700
069800     MOVE STRI-STEDIT  TO STR2-STEDIT.                            00069800
069900     MOVE STRC-STEDIT  TO STR3-STEDIT.                            00069900
070000     MOVE STRA-STEDIT  TO FLD-STEDIT.                             00070000
070100     GO TO EXIT-STEDIT.                                           00070100
070200 COMP-STRING-STEDIT.                                              00070200
070300     IF STR0-STEDIT = STR2-STEDIT                                 00070300
070400         MOVE   '99'   TO RTC-STEDIT                              00070400
070500     ELSE                                                         00070500
070600         MOVE   '88'   TO RTC-STEDIT.                             00070600
070700     GO TO EXIT-STEDIT.                                           00070700
070800 COMPARE-STRING-STEDIT.                                           00070800
070900     MOVE  SUB-STEDIT  TO BYT-STEDIT.                             00070900
071000     COMPUTE OCC1-STEDIT = BYT-STEDIT - 1.                        00071000
071100     COMPUTE OCC3-STEDIT = 2560 - (OCC1-STEDIT + OCC2-STEDIT).    00071100
071200     IF OCC3-STEDIT IS NEGATIVE                                   00071200
071300         MOVE  ZEROES  TO OCC3-STEDIT.                            00071300
071400     MOVE  FLD-STEDIT  TO STRA-STEDIT.                            00071400
071500     IF STR0-STEDIT = STR2-STEDIT                                 00071500
071600         MOVE   '99'   TO RTC-STEDIT                              00071600
071700         GO TO EXIT-STEDIT.                                       00071700
071800 COMPARE-LOOP-STEDIT.                                             00071800
071900     ADD       1       TO SUB-STEDIT.                             00071900
072000     IF SUB-STEDIT < 2561                                         00072000
072100         IF BYT0-STEDIT (1) = INB-STEDIT                          00072100
072200             GO TO COMPARE-STRING-STEDIT                          00072200
072300         ELSE                                                     00072300
072400             GO TO COMPARE-LOOP-STEDIT.                           00072400
072500     MOVE     '88'     TO RTC-STEDIT.                             00072500
072600 EXIT-STEDIT.                                                     00072600
072700     MOVE    ZEROES    TO SUB-STEDIT.                             00072700
072800******************************************************************00072800
072900*    END OF PROGRAM                                              *00072900
073000******************************************************************00073000
073100 Z00-END-OF-PROGRAM.                                              00073100
073200     EXEC CICS SEND                                               00073200
073300               FROM(EJECT-FORMS)                                  00073300
073400               LENGTH(EJECT-LEN)                                  00073400
073500               CTLCHAR(WRTNLEOM)                                  00073500
073600               ERASE                                              00073600
073700               END-EXEC.                                          00073700
073800*                                                                 00073800
073900     EXEC CICS DELETEQ TS                                         00073900
074000               QUEUE(TSDLIQUE)                                    00074000
074100               END-EXEC.                                          00074100
074200*                                                                 00074200
074300     EXEC CICS RETURN                                             00074300
074400               END-EXEC.                                          00074400
074500******************************************************************00074500
074600*    DUMMY "STOP RUN" TO AVOID COMPILER MESSAGE                  *00074600
074700******************************************************************00074700
074800     STOP RUN.                                                    00074800
074900                                                                  00074900
