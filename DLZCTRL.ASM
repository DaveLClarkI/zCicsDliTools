DLZ     TITLE  'D L Z C T R L     -   D L / I   R E G I O N   C O N T RX00000100
                O L L E R   I N T E R F A C E'                          00000200
* ******************************************************************* * 00000300
*                                                                     * 00000400
*       D O S / V S E   D L / I   D Y N A M I C   R E G I O N         * 00000500
*              C O N T R O L L E R   I N T E R F A C E                * 00000600
*                                                                     * 00000700
* DETERMINES IF MPS IS ACTIVE OR NOT THEN FETCHES THE APROPRIATE DL/I * 00000800
* REGION CONTROLLER (BATCH=DLZRRC00 OR MPS=DLZMPI00) ACCORDINGLY.     * 00000900
* ******************************************************************* * 00001000
        SPACE  3                                                        00001100
* ******************************************************************* * 00001200
*       REGISTER USAGE                                                * 00001300
* ******************************************************************* * 00001400
*       R0     - RESERVED                                             * 00001500
*       R1     - RESERVED                                             * 00001600
*       R2     - ADDRESS OF SELECTED REGION CONTROLLER NAME           * 00001700
*       R3     - LENGTH OF CONSOLE MESSAGE FOR OUTPUT                 * 00001800
*       R4     - SAVE R15                                             * 00001900
*       R5     - NOT USED                                             * 00002000
*       R6     - NOT USED                                             * 00002100
*       R7     - NOT USED                                             * 00002200
*       R8     - NOT USED                                             * 00002300
*       R9     - NOT USED                                             * 00002400
*       R10    - BAL R10,OUTPUT                                       * 00002500
*       R11    - LA  R11,MPSXPCC                                      * 00002600
*       R12    - "DLZCTRL" CSECT BASE ADDR REGISTER                   * 00002700
*       R13    - REGISTER SAVE AREA ADDRESS (ON ENTRY)                * 00002800
*       R14    - CALLER'S RETURN ADDRESS (ON ENTRY)                   * 00002900
*       R15    - "DLZCTRL" ENTRY POINT ADDRESS (ON ENTRY)             * 00003000
* ******************************************************************* * 00003100
        EJECT                                                           00003200
* ******************************************************************* * 00003300
*                                                                     * 00003400
*       CONTROL SECTION                                               * 00003500
*                                                                     * 00003600
* ******************************************************************* * 00003700
        SPACE  3                                                        00003800
DLZCTRL CSECT                                                           00003900
        USING  *,R15               .ESTABLISH PROGRAM BASE REGISTER     00004000
        B      START               .BRANCH AROUND MODULE NAME CONSTANT  00004100
*                                                                     * 00004200
        DC     C'DLZCTRL '         .MODULE NAME CONSTANT                00004300
        DC     C'2.0 '             .VERSION.MODIFICATION CONSTANT       00004400
*                                                                     * 00004500
START   EQU    * . ESTABLISH ADDRESSABILITY                             00004600
        LR     R12,R15                                                  00004700
        DROP   R15                                                      00004800
        USING  DLZCTRL,R12                                              00004900
*                                                                     * 00005000
BEGIN   EQU    * . SETUP TO TEST FOR MPS                                00005100
        OPEN   CONSOLE             .OPEN CONSOLE FOR MESSAGES           00005200
*                                                                     * 00005300
        SUBSID NOTIFY,NAME=DLIID   .MAKE DL/I KNOWN                     00005400
        LTR    R15,R15             .IF NO ERRORS DETECTED               00005500
        BZ     SUBOK               .  CONTINUE                          00005600
        CLM    R15,1,RETC16        .CHECK VSE/AF 1.3.5 RC               00005700
        BE     SUBOK               .  VALID RC: CONTINUE                00005800
*                                                                     * 00005900
        LR     R4,R15              .SAVE RETURN CODE                    00006000
        MVC    IOAREA(L'MSG1),MSG1 .SELECT SUBSID ERROR MSG             00006100
        LA     R3,L'MSG1           .PUT MESSAGE LENGTH IN REG 3         00006200
        BAL    R10,OUTPUT          .PUT MESSAGE ON CONSOLE              00006300
        LR     R15,R4              .RESTORE RETURN CODE                 00006400
        DUMP   RC=(R15)            .RETURN TO SYSTEM                    00006500
*                                                                     * 00006600
SUBOK   EQU    * . TEST CROSS-PARTITION CONTROL BLOCK                   00006700
        LA     R11,MPSXPCCB        .GET ADDRESS OF DSECT                00006800
        USING  MAPXPCCB,R11        .ESTABLISH ADDRESSABILITY            00006900
*                                                                     * 00007000
        XPCC   XPCCB=(R11),FUNC=IDENT                                   00007100
        LTR    R15,R15             .IS MPS ACTIVE?                      00007200
        BZ     NOMPS                                                    00007300
        TM     IJBXRETC,IJBXDAPP+IJBXAPSP                               00007400
        BZ     NOMPS                                                    00007500
*                                                                     * 00007600
MPS     EQU    * . PREPARE FOR MPS ENVIRONMENT                          00007700
        LA     R2,=C'DLZMPI00'     .SELECT MPS REGION CONTROLLER        00007800
        MVC    IOAREA(L'MSG2),MSG2 .AND ASSOCIATED MESSAGE              00007900
        LA     R3,L'MSG2           .PUT MESSAGE LENGTH IN REG 3         00008000
*                                                                     * 00008100
        B      DONE                .GO FINISH PROCESSING                00008200
*                                                                     * 00008300
NOMPS   EQU    * . PREPARE FOR NON-MPS ENVIRONMENT                      00008400
        LA     R2,=C'DLZRRC00'     .SELECT BATCH REGION CONTROLLER      00008500
        MVC    IOAREA(L'MSG3),MSG3 .AND ASSOCIATED MESSAGE              00008600
        LA     R3,L'MSG3                                                00008700
*                                                                     * 00008800
DONE    EQU    * . FINISH DL/I CONTROLLER SELECTION                     00008900
        BAL    R10,OUTPUT          .PUT MESSAGE ON CONSOLE              00009000
*                                                                     * 00009100
        XPCC   XPCCB=(R11),FUNC=TERMIN                                  00009200
        SUBSID REMOVE,NAME=DLIID                                        00009300
*                                                                     * 00009400
        FETCH  (R2)                .FETCH SELECTED PHASE                00009500
*                                                                     * 00009600
* ******************************************************************* * 00009700
*                                                                     * 00009800
OUTPUT  EQU    * . DISPLAY MESSAGES ON CONSOLE                          00009900
        PUT    CONSOLE             .DISPLAY MESSAGE ON CONSOLE          00010000
        CLOSE  CONSOLE             .CLOSE CONSOLE                       00010100
        BR     R10                                                      00010200
*                                                                     * 00010300
* ******************************************************************* * 00010400
        EJECT                                                           00010500
* ******************************************************************* * 00010600
*       EQUATES                                                       * 00010700
* ******************************************************************* * 00010800
        SPACE  3                                                        00010900
R0      EQU    0                   .REGISTER 0 EQUATE                   00011000
R1      EQU    1                   .REGISTER 1 EQUATE                   00011100
R2      EQU    2                   .REGISTER 2 EQUATE                   00011200
R3      EQU    3                   .REGISTER 3 EQUATE                   00011300
R4      EQU    4                   .REGISTER 4 EQUATE                   00011400
R5      EQU    5                   .REGISTER 5 EQUATE                   00011500
R6      EQU    6                   .REGISTER 6 EQUATE                   00011600
R7      EQU    7                   .REGISTER 7 EQUATE                   00011700
R8      EQU    8                   .REGISTER 8 EQUATE                   00011800
R9      EQU    9                   .REGISTER 9 EQUATE                   00011900
R10     EQU    10                  .REGISTER 10 EQUATE                  00012000
R11     EQU    11                  .REGISTER 10 EQUATE                  00012100
R12     EQU    12                  .REGISTER 10 EQUATE                  00012200
R13     EQU    13                  .REGISTER 10 EQUATE                  00012300
R14     EQU    14                  .REGISTER 10 EQUATE                  00012400
R15     EQU    15                  .REGISTER 10 EQUATE                  00012500
        SPACE  3                                                        00012600
* ******************************************************************* * 00012700
        EJECT                                                           00012800
* ******************************************************************* * 00012900
*       WORKING STORAGE                                               * 00013000
* ******************************************************************* * 00013100
        SPACE  3                                                        00013200
MSG1    DC     C'ERROR ON "SUBSID NOTIFY=DLI", TERMINATING...'          00013300
MSG2    DC     C'MPS ACTIVE - FETCHING DL/I MPS REGION CONTROLLER'      00013400
MSG3    DC     C'MPS INACTIVE - FETCHING DL/I BATCH REGION CONTROLLER'  00013500
        SPACE  1                                                        00013600
RETC16  DC     AL1(16)             .SUBSID RC 'UNKNOWN NAME' VSE 1.3.5  00013700
        SPACE  1                                                        00013800
DLIID   DS     0CL8                .DL/I SUBSYSTEM ID                   00013900
        DC     CL7'DLI'                                                 00014000
        DC     X'00'                                                    00014100
        SPACE  1                                                        00014200
IOAREA  DC     CL80' '             .CONSOLE I/O AREA                    00014300
        SPACE  3                                                        00014400
        LTORG                                                           00014500
        SPACE  3                                                        00014600
* ******************************************************************* * 00014700
        EJECT                                                           00014800
* ******************************************************************* * 00014900
*       CONSOLE DTF                                                   * 00015000
* ******************************************************************* * 00015100
        SPACE  3                                                        00015200
CONSOLE DTFCN  DEVADDR=SYSLOG,IOAREA1=IOAREA,BLKSIZE=80,               X00015300
               RECSIZE=(3),RECFORM=UNDEF,MODNAME=DLZCNSL                00015400
        SPACE  3                                                        00015500
* ******************************************************************* * 00015600
        EJECT                                                           00015700
* ******************************************************************* * 00015800
*       XPCCB MAP                                                     * 00015900
* ******************************************************************* * 00016000
        SPACE  3                                                        00016100
MPSXPCCB XPCCB APPL=SYSDLIO1,TOAPPL=SYSDLIB1,BUFFER=(B1,B1LN)           00016200
B1      DS     CL60                                                     00016300
B1LN    EQU    *-B1                                                     00016400
        SPACE  1                                                        00016500
MAPXPCCB MAPXPCCB                                                       00016600
        SPACE  3                                                        00016700
* ******************************************************************* * 00016800
        SPACE  3                                                        00016900
        END                                                             00017000
