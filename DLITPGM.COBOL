000100******************************************************************00000100
000200*                                                                *00000200
000300*    IDENTIFICATION DIVISION                                     *00000300
000400*                                                                *00000400
000500******************************************************************00000500
000600 IDENTIFICATION DIVISION.                                         00000600
000700 PROGRAM-ID.    DLITPGM.                                          00000700
000800 AUTHOR.        DAVE L CLARK.                                     00000800
000900 DATE-WRITTEN.  MARCH 1985.                                       00000900
001000 DATE-COMPILED.                                                   00001000
001100 INSTALLATION.  CLARKE DIVISION - COOPER INDUSTRIES.              00001100
001200 SECURITY.      VIA CICS/VS INTERNAL TRANSACTION SECURITY.        00001200
001300 REMARKS.       IMS/VS DL/I 'CALL' ON-LINE TEST PROGRAM;          00001300
001400                TRANID=DLIT, RESTRICTS 'UPDATE INTENT' PSB,       00001400
001500                TRANID=DLUT, UNRESTRICTED PSB SCHEDULING,         00001500
001600                TRANID=DLIS, INQUIRY + PCB STATUS DISPLAY,        00001600
001700                TRANID=DLUS, UPDATE + PCB STATUS DISPLAY,         00001700
001800                TRANID=DLIP, INQUIRY + PRINTING OF RETRIEVALS,    00001800
001900                TRANID=DLUP, UPDATE + PRINTING OF RETRIEVALS.     00001900
002000******************************************************************00002000
002100******************************************************************00002100
002200**                                                              **00002200
002300** NARRATIVE:                                                   **00002300
002400**                                                              **00002400
002500**     This application is provided to fill the need for a      **00002500
002600** dynamic tool to test out sequences of IMS/VS DL/I calls in   **00002600
002700** an on-line environment.  This function is fulfilled by       **00002700
002800** providing an interactive session where the programmer can    **00002800
002900** fill in specific data requirements which define the scope of **00002900
003000** his/her desired CALL and get back detailed output of the     **00003000
003100** CALL results as if it had been made by his/her own           **00003100
003200** application.                                                 **00003200
003300**     Due to screen size limitations, and an effort to limit   **00003300
003400** the scope of this application, some restrictions have been   **00003400
003500** applied to the kind and content of the IMS/VS DL/I CALLs     **00003500
003600** supported.                                                   **00003600
003700**     1) No DL/I system calls, of any kind, are supported.     **00003700
003800**     2) The SSA format used does not allow the specification  **00003800
003900**        of command codes nor the use of multiple              **00003900
004000**        qualifications in the same SSA.                       **00004000
004100**     3) Qualified SSAs may only specify key field contents up **00004100
004200**        to a maximum of 120 bytes (58 bytes if specified in   **00004200
004300**        the optional hex format).                             **00004300
004400**     This application, during the majority of its execution,  **00004400
004500** runs in true conversational mode.  Its use is necessary to   **00004500
004600** provide support for testing sequences of DL/I calls.  In     **00004600
004700** other words, if the PSB is terminated between calls (as it   **00004700
004800** is during psuedo-conversational execution) then an actual    **00004800
004900** picture of what these calls would do in an actual            **00004900
005000** application could not be obtained.  To offset the use of     **00005000
005100** true conversational mode, transaction(s) associated with     **00005100
005200** this application should have 'terminal read timeout' times   **00005200
005300** specified to limit the length of time the application will   **00005300
005400** wait for a terminal response.                                **00005400
005500**     The rest of its execution time, the application assigns  **00005500
005600** a transaction id to the terminal before it terminates.       **00005600
005700** This, while allowing the application the freedom of not      **00005700
005800** having a transaction id on the screen, tells CICS/VS to      **00005800
005900** treat the screen wholly as data to be passed to the assigned **00005900
006000** transaction id whenever any terminal activity is detected.   **00006000
006100** This was done so that accidental pressing of the 'CLEAR'     **00006100
006200** key, out of some habit, would not destroy the flow of the    **00006200
006300** transaction.  CICS/VS would properly invoke the assigned     **00006300
006400** transaction anyway and the application associated will       **00006400
006500** 'know' the CLEAR key was pressed and will restore the screen **00006500
006600** contents.                                                    **00006600
006700**                                                              **00006700
006800** FUNCTIONS:                                                   **00006800
006900**                                                              **00006900
007000**     Two different transactions may be associated with this   **00007000
007100** application in order to restrict 'update intent', during the **00007100
007200** scheduling of a PSB, as follows:                             **00007200
007300**     'DLIT' - restricts the scheduling of 'update' PSBs       **00007300
007400**     'DLUT' - allows unrestricted scheduling of any PSB       **00007400
007500** In addition a variation on the above mentioned transactions  **00007500
007600** will cause this application to display the PCB Status Screen **00007600
007700** immediately after scheduling the requested PSB, and before   **00007700
007800** displaying the Parameter Request Screen, as follows:         **00007800
007900**     'DLIS' - show PCB Status Screen & restrict updates       **00007900
008000**     'DLUS' - show PCB Status Screen & allow updates          **00008000
008100** Yet another variation of these transactions will cause       **00008100
008200** all segment retrievals to be queued up in parallel to their  **00008200
008300** display, for automatic printing when the transaction is      **00008300
008400** finally terminated, as follows:                              **00008400
008500**     'DLIP' - queue retrievals for printing & restrict update **00008500
008600**     'DLUP' - queue retrievals for printing & allow updates   **00008600
008700**                                                              **00008700
008800** On the PSB Request Screen:                                   **00008800
008900**     PF1/13 - displays appropriate HELP screen                **00008900
009000**     PF3/15 - terminates the transaction                      **00009000
009100**     CLEAR  - refreshes the screen                            **00009100
009200**     ENTER  - attempts to schedule the specified PSB then     **00009200
009300**              continues with the Parameter Request Screen or, **00009300
009400**              if DLIS/DLUS used, with the PCB Status Display. **00009400
009500**                                                              **00009500
009600** On the PCB Status Display:                                   **00009600
009700**     PF1/13 - displays appropriate HELP screen                **00009700
009800**     PF3/15 - terminates the scheduled PSB and returns to the **00009800
009900**              PSB Request Screen                              **00009900
010000**     CLEAR  - restores the screen unaltered                   **00010000
010100**     ENTER  - continues with the Parameter Request Screen     **00010100
010200**                                                              **00010200
010300** On the Parameter Request Screen:                             **00010300
010400**     PF1/13 - displays appropriate HELP or ERROR screen       **00010400
010500**     PF3/15 - terminates the scheduled PSB and returns to the **00010500
010600**              PSB Request Screen or, if DLIS/DLUS used,       **00010600
010700**              leaves the PSB scheduled and returns to the PCB **00010700
010800**              Status Display.                                 **00010800
010900**     CLEAR  - refreshes the screen                            **00010900
011000**     ENTER  - attempts to execute the specified call then     **00011000
011100**              continues with the Results Display Screen.      **00011100
011200**                                                              **00011200
011300**     KEY VALUE CONTENTS CAN BE SPECIFIED IN CHARACTER OR HEX. **00011300
011400** IN CHARACTER YOU HAVE THE OPTION OF USING THE FIELD MARK KEY.**00011400
011500** THE PROGRAM WILL SUBSTITUTE LOW-VALUES.                      **00011500
011600**     TO SIGNAL HEX KEY VALUE INPUT BEGIN THE FIELD WITH AN    **00011600
011700** UPPER CASE "X" AND A SINGLE QUOTE (') AND END THE FIELD WITH **00011700
011800** A SINGLE QUOTE.                                              **00011800
011900**     YOU MUST HAVE LOW-VALUES FOLLOWING THE KEY FIELD CONTENTS**00011900
012000** IN ORDER FOR THE PROGRAM TO DETERMINE THE LENGTH.  WHEN THE  **00012000
012100** PARAMETER REQUEST SCREEN IS REDISPLAYED THE LOW-VALUES DO NOT**00012100
012200** HAVE TO BE REENTER.                                          **00012200
012300**                                                              **00012300
012400** On the Results Display Screen:                               **00012400
012500**     PF1/13 - displays appropriate HELP or ERROR screen       **00012500
012600**     PF3/15 - returns to the Parameter Request Screen         **00012600
012700**     PF7/19 - scrolls the Segment I/O Area forward            **00012700
012800**     PF8/20 - scrolls the Segment I/O Area backward           **00012800
012900**     CLEAR  - restores the screen unaltered                   **00012900
013000**     ENTER  - re-executes the same call but allows a modified **00013000
013100**              'Function Code' value then redisplays this      **00013100
013200**              screen with the new results.                    **00013200
013300**     When call results are being displayed - if the function  **00013300
013400**         used was any of the three 'get hold' functions, the  **00013400
013500**         Segment I/O Area will be made available for input to **00013500
013600**         facilitate the REPL & ISRT functions.                **00013600
013700**                                                              **00013700
013800** INPUT:                                                       **00013800
013900**                                                              **00013900
014000** Terminal input using:                                        **00014000
014100**     Mapset:  DLITMS0                                         **00014100
014200**        Map:  SCHEMAP   - PSB Request Screen                  **00014200
014300**              PARMMAP   - Parameter Request Screen            **00014300
014400**              DSPLMAP   - Results Display Screen              **00014400
014500**                                                              **00014500
014600**     Database inputs do occur and the retrieved data is       **00014600
014700** formatted for output in a hex-character dump format display. **00014700
014800** Since the databases that may be accessed at any given time   **00014800
014900** varies, and will increase as more databases are created in   **00014900
015000** the future, no list is available here.  You should see the   **00015000
015100** PSBGEN listing for the PSB scheduled to see which databases  **00015100
015200** might be accessed, or use DLIS/DLUS transactions to obtain   **00015200
015300** the PCB Status Display which lists the DBDs associated with  **00015300
015400** the PCBs in the sceduled PSB.                                **00015400
015500**                                                              **00015500
015600** OUTPUT:                                                      **00015600
015700**                                                              **00015700
015800** Terminal output using:                                       **00015800
015900**     Mapset:  DLITMS0                                         **00015900
016000**        Map:  SCHEMAP   - PSB Request Screen                  **00016000
016100**              PCBSMAP   - PCB Status Display                  **00016100
016200**              PARMMAP   - Parameter Request Screen            **00016200
016300**              DSPLMAP   - Results Display Screen              **00016300
016400**     Mapset:  DLITMS1                                         **00016400
016500**        Map:  HELP100   - PSB Request Screen Help             **00016500
016600**              HELP200 thru    (2 maps)                        **00016600
016700**                HELP201 - PCB Status Display Help             **00016700
016800**              HELP300 thru    (2 maps)                        **00016800
016900**                HELP301 - Parameter Request Screen Help       **00016900
017000**              EROR302   - COUNT Field Entry Error             **00017000
017100**              EROR303   - PCB Field Entry Error               **00017100
017200**              EROR304   - KEY FIELD CONTENTS Hex Entry Error  **00017200
017300**              HELP400 thru    (4 maps)                        **00017300
017400**                HELP403 - Results Display Screen Help         **00017400
017500**              EROR404   - SEGMENT I/O AREA Hex Entry Error    **00017500
017600**     Mapset:  DLITMS2                                         **00017600
017700**        Map:  HELP4     - STATUS CODE Help Missing Note       **00017700
017800**              HELP4AB thru    (33 maps)                       **00017800
017900**                HELP4XX - STATUS CODE Values Meaning Help     **00017900
018000**                                                              **00018000
018100**     In addition, there are some non-BMS terminal outputs in  **00018100
018200** the form of transaction termination messages.  The three     **00018200
018300** non-abend transaction termination methods (requested         **00018300
018400** termination, terminal timeout termination, and system error  **00018400
018500** termination) are documented thereby.                         **00018500
018600**                                                              **00018600
018700** REFERENCES:                                                  **00018700
018800**                                                              **00018800
018900** For "Linkage Section" techniques employed, see:              **00018900
019000**     "CICS/VS APRM (Command Level)" - SC33-0077               **00019000
019100**     Part 1 - "Command-Level Programming"                     **00019100
019200**     Chapter 1.4 - "Programming Techniques and Restrictions"  **00019200
019300**     Section - "Cobol Considerations"                         **00019300
019400**     Heading - "Base Locator for Linkage (BLL)"               **00019400
019500**                                                              **00019500
019600** For "Linkage Section" techniques employed, see:              **00019600
019700**     "CICS/VS APRM (Command Level)" - SC33-0077               **00019700
019800**     Part 1 - "Command-Level Programming"                     **00019800
019900**     Chapter 1.4 - "Programming Techniques and Restrictions"  **00019900
020000**     Section - "Cobol Considerations"                         **00020000
020100**     Heading - "Base Locator for Linkage (BLL)"               **00020100
020200**     Paragraph - "BLL and the Optimization Feature"           **00020200
020300**                                                              **00020300
020400******************************************************************00020400
020500******************************************************************00020500
020600/*****************************************************************00020600
020700*                                                                *00020700
020800*    ENVIRONMENT DIVISION                                        *00020800
020900*                                                                *00020900
021000******************************************************************00021000
021100 ENVIRONMENT DIVISION.                                            00021100
021200 CONFIGURATION SECTION.                                           00021200
021300/*****************************************************************00021300
021400*                                                                *00021400
021500*    DATA DIVISION                                               *00021500
021600*                                                                *00021600
021700******************************************************************00021700
021800 DATA DIVISION.                                                   00021800
021900******************************************************************00021900
022000*                                                                *00022000
022100*    WORKING-STORAGE SECTION                                     *00022100
022200*                                                                *00022200
022300******************************************************************00022300
022400 WORKING-STORAGE SECTION.                                         00022400
022500 77  FILLER                      PIC X(52)    VALUE               00022500
022600     '***** ONLINE DL/I TEST PROGRAM - DAVE L. CLARK *****'.      00022600
022700 77  SUB-LINE                    PIC 9        VALUE ZERO.         00022700
022800 77  SUB1                        PIC 9        VALUE ZERO.         00022800
022900 77  SUB                         PIC 99       VALUE ZEROES.       00022900
023000 77  SUBH                        PIC 999      VALUE ZEROES.       00023000
023100 77  SUB-PORTION                 PIC 999      VALUE ZEROES.       00023100
023200 77  SUB-BYTE                    PIC 9999     VALUE ZEROES.       00023200
023300 77  MAP-VALUE                   PIC X        VALUE LOW-VALUE.    00023300
023400****** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'1E' *******00023400
023500 77  FIELD-MARK                  PIC X        VALUE ''.          00023500
023600****** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'EE' *******00023600
023700 77  MASK-BYTE                   PIC X        VALUE 'Ó'.          00023700
023800***** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'1804' ******00023800
023900 77  FN-SEND-MAP                 PIC XX       VALUE 'œ'.         00023900
024000 77  SAVE-CODE                   PIC XX       VALUE SPACES.       00024000
024100 77  FUNCHOLD                    PIC X(4)     VALUE SPACES.       00024100
024200 77  ABEND-CODE                  PIC X(4)     VALUE '    '.       00024200
024300 77  NORMAL                      PIC X(6)     VALUE LOW-VALUES.   00024300
024400 77  REQUEST-DBD-NAME            PIC X(8)     VALUE 'DBDNAME?'.   00024400
024500 77  LOWER-CASE     PIC X(26)  VALUE 'abcdefghijklmnopqrstuvwxyz'.00024500
024600 77  UPPER-CASE     PIC X(26)  VALUE 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.00024600
024700***** THE FOLLOWING LITERAL CONTAINS THE HEX VALUES FROM:   ******00024700
024800***** X'00' THROUGH X'3F' INCLUSIVE AND THE HEX VALUE X'FF' ******00024800
024900 77  NON-DISPLAY                 PIC X(65)    VALUE ' œ	†—Ž00024900
025000-    '…‡’€‚ƒ„
ˆ‰Š‹Œ‘“”•–˜™š›žŸ'.      00025000
025100******************************************************************00025100
025200*    APPLICATION WORK AREAS                                      *00025200
025300******************************************************************00025300
025400 01  HEX-DATA.                                                    00025400
025500     05 FILLER PIC X(32) VALUE '000102030405060708090A0B0C0D0E0F'.00025500
025600     05 FILLER PIC X(32) VALUE '101112131415161718191A1B1C1D1E1F'.00025600
025700     05 FILLER PIC X(32) VALUE '202122232425262728292A2B2C2D2E2F'.00025700
025800     05 FILLER PIC X(32) VALUE '303132333435363738393A3B3C3D3E3F'.00025800
025900     05 FILLER PIC X(32) VALUE '404142434445464748494A4B4C4D4E4F'.00025900
026000     05 FILLER PIC X(32) VALUE '505152535455565758595A5B5C5D5E5F'.00026000
026100     05 FILLER PIC X(32) VALUE '606162636465666768696A6B6C6D6E6F'.00026100
026200     05 FILLER PIC X(32) VALUE '707172737475767778797A7B7C7D7E7F'.00026200
026300     05 FILLER PIC X(32) VALUE '808182838485868788898A8B8C8D8E8F'.00026300
026400     05 FILLER PIC X(32) VALUE '909192939495969798999A9B9C9D9E9F'.00026400
026500     05 FILLER PIC X(32) VALUE 'A0A1A2A3A4A5A6A7A8A9AAABACADAEAF'.00026500
026600     05 FILLER PIC X(32) VALUE 'B0B1B2B3B4B5B6B7B8B9BABBBCBDBEBF'.00026600
026700     05 FILLER PIC X(32) VALUE 'C0C1C2C3C4C5C6C7C8C9CACBCCCDCECF'.00026700
026800     05 FILLER PIC X(32) VALUE 'D0D1D2D3D4D5D6D7D8D9DADBDCDDDEDF'.00026800
026900     05 FILLER PIC X(32) VALUE 'E0E1E2E3E4E5E6E7E8E9EAEBECEDEEEF'.00026900
027000     05 FILLER PIC X(32) VALUE 'F0F1F2F3F4F5F6F7F8F9FAFBFCFDFEFF'.00027000
027100 01  HEX-TABLE  REDEFINES  HEX-DATA.                              00027100
027200     05  HEX-ENTRY               PIC XX                           00027200
027300                     OCCURS 256  INDEXED BY HEX-SUB.              00027300
027400*                                                                 00027400
027500* CONVERSION TO HEX IS ACCOMPLISHED BY USING A BINARY NUMERIC     00027500
027600* FIELD (COBOL "USAGE IS COMPUTATIONAL" CLAUSE) SINCE IN THIS     00027600
027700* FIELD NUMERIC VALUES ARE REPRESENTED IN HEXIDECIMAL NOTATION.   00027700
027800* THE VALUES WE ARE INTERESTED IN ARE FROM 0 TO 255 ( OR 00 TO FF 00027800
027900* IN HEX) SO THE "COMP" FIELD IS ONLY DEFINED TO USE 2-BYTES.  IN 00027900
028000* BINARY PACKED FORMAT, THESE VALUES CORRESPOND TO EACH OF THE    00028000
028100* EBCDIC CHARACTERS.  THUS, MOVING A CHARACTER INTO THE LAST BYTE 00028100
028200* OF THE "COMP" FIELD ("CHAR-VALUE" BELOW) YIELDS A NUMERIC VALUE 00028200
028300* IN THAT "COMP" FIELD ("HEX-VALUE" BELOW) EQUIVALENT TO THE      00028300
028400* DECIMAL VALUE FOR THE EBCDIC CHARACTER. THIS VALUE (PLUS 1      00028400
028500* BECAUSE IT'S FROM 0 TO 255) IS THEN USED TO SUBSCRIPT THE       00028500
028600* EQUIVALENT TWO-BYTE HEX VALUE OUT OF THE TABLE ABOVE.           00028600
028700*                                                                 00028700
028800 01  HEX-VALUE                   PIC S9(4)    COMP   VALUE ZEROES.00028800
028900 01  FILLER  REDEFINES  HEX-VALUE.                                00028900
029000     05  FILLER                  PIC X.                           00029000
029100     05  CHAR-VALUE              PIC X.                           00029100
029200*                                                                 00029200
029300 01  DECODE-TO-HEX.                                               00029300
029400     05  CH-BYT      OCCURS 16   PIC X.                           00029400
029500*                                                                 00029500
029600 01  HEX-HOLD-AREA.                                               00029600
029700     05  HX-BYT      OCCURS 16   PIC XX.                          00029700
029800 01  FILLER  REDEFINES  HEX-HOLD-AREA.                            00029800
029900     05  HX-WRD      OCCURS 4    PIC X(8).                        00029900
030000*                                                                 00030000
030100* CONVERSION FROM HEX IS ACCOMPLISHED BY SEARCHING THE HEX TABLE  00030100
030200* ABOVE UNTIL THE SPECIFIED TWO-BYTE HEX VALUE IS FOUND.  THE     00030200
030300* SUBSCRIPT FOR THIS VALUE (MINUS 1 BECAUSE WE WANT THE NUMBERS   00030300
030400* TO BE FROM 0 TO 255) IS MOVED TO A "COMP" FIELD ("HEX-VALUE"    00030400
030500* ABOVE) WHICH FORMS A CHARACTER VALUE IN THE LAST BYTE OF THAT   00030500
030600* "COMP" FIELD ("CHAR-VALUE" ABOVE).  THIS IS BACAUSE THE BINARY  00030600
030700* VALUE FOR CHARACTER AND THAT FOR BINARY PACKED NUMERICS ARE ALL 00030700
030800* STORED IN THE SAME FASION.                                      00030800
030900*                                                                 00030900
031000 01  DECODE-FROM-HEX.                                             00031000
031100     05  HX-BYTE     OCCURS 58   PIC XX.                          00031100
031200*                                                                 00031200
031300 01  CHAR-HOLD-AREA.                                              00031300
031400     05  CH-BYTE     OCCURS 58   PIC X.                           00031400
031500*                                                                 00031500
031600* CONVERTING NUMBERS GREATER THAN 255 TO HEX IS ACCOMPLISHED BY   00031600
031700* USING A BINARY NUMERIC FIELD (COBOL "USAGE IS COMPUTATIONAL"    00031700
031800* CLAUSE) WHICH WILL USE 4 BYTES OF STORAGE.  THE MAXIMUM VALUE   00031800
031900* THIS SETUP CAN HANDLE IS 16,777,215.  THEN, USING EACH OF THE   00031900
032000* LAST THREE BYTES OF THIS FIELD ("HEX-CHAR" BELOW), THE CHAR-    00032000
032100* ACTERS PRODUCED CAN BE MOVED INTO THE LAST BYTE OF THE 2-BYTE   00032100
032200* "COMP" FIELD ABOVE ("CHAR-VALUE") YIELDING A NUMERIC VALUE IN   00032200
032300* THAT "COMP" FIELD ("HEX-VALUE" ABOVE) EQUIVALENT TO THE DECIMAL 00032300
032400* VALUE OF THAT EBCDIC CHARACTER.  THIS VALUE (PLUS 1 BECAUSE IT'S00032400
032500* FROM 0 TO 255) IS USED TO SUBSCRIPT THE EQUIVALENT TWO-BYTE HEX 00032500
032600* VALUE OUT OF THE HEX TABLE ABOVE.                               00032600
032700*                                                                 00032700
032800 01  NUMBER-VALUE                PIC S9(8)    COMP   VALUE ZEROES.00032800
032900 01  FILLER  REDEFINES  NUMBER-VALUE.                             00032900
033000     05  FILLER                  PIC X.                           00033000
033100     05  HEX-CHAR    OCCURS 3    PIC X.                           00033100
033200*                                                                 00033200
033300************** TRIM VARIABLE LENGTH FIELD TO LENGTH **************00033300
033400 01  VAR-LENGTH                  PIC S9(4)    COMP   VALUE +0256. 00033400
033500 01  VAR-VALUE.                                                   00033500
033600     05  VAR-BYTE                PIC X                            00033600
033700                     OCCURS 256  DEPENDING ON VAR-LENGTH.         00033700
033800*                                                                 00033800
033900 01  VAR-HEXLEN                  PIC S9(4)    COMP   VALUE +0058. 00033900
034000 01  VAR-HEXVAL.                                                  00034000
034100     05  VAR-TEST                PIC XX.                          00034100
034200     05  VAR-HEX                 PIC XX                           00034200
034300                     OCCURS 58   DEPENDING ON VAR-HEXLEN.         00034300
034400     05  FILLER                  PIC XX.                          00034400
034500 01  HEX-QUOTED.                                                  00034500
034600     05  FILLER                  PIC X        VALUE 'X'.          00034600
034700     05  FILLER                  PIC X        VALUE QUOTE.        00034700
034800******************************************************************00034800
034900*    OPERANDS FOR "START" COMMAND                                *00034900
035000******************************************************************00035000
035100 01  PRINT-TRAN                  PIC X(4)     VALUE 'DLXP'.       00035100
035200 01  PRINT-TERM                  PIC X(4)     VALUE 'P001'.       00035200
035300******************************************************************00035300
035400*    TEMP STORAGE CONTROL AREAS                                  *00035400
035500******************************************************************00035500
035600 01  TSDLIQUE.                                                    00035600
035700     05  QUEUE-TRAN              PIC X(4)     VALUE SPACES.       00035700
035800     05  QUEUE-TASK              PIC S9(7)    COMP-3 VALUE ZEROES.00035800
035900 01  TSRECLEN                    PIC S9(4)    COMP   VALUE +0008. 00035900
036000 01  TSSEGLEN                    PIC S9(4)    COMP   VALUE +4000. 00036000
036100******************************************************************00036100
036200*    DL/I CONTROL AREAS                                          *00036200
036300******************************************************************00036300
036400 01  FUNC-GU                     PIC X(4)     VALUE 'GU  '.       00036400
036500 01  FUNC-PCB                    PIC X(4)     VALUE 'PCB '.       00036500
036600 01  FUNC-TERM                   PIC X(4)     VALUE 'TERM'.       00036600
036700 01  SSA1-IOA                    PIC X(140)   VALUE SPACES.       00036700
036800 01  SSA2-IOA                    PIC X(140)   VALUE SPACES.       00036800
036900 01  SSA3-IOA                    PIC X(140)   VALUE SPACES.       00036900
037000 01  SSA4-IOA                    PIC X(140)   VALUE SPACES.       00037000
037100 01  SSA5-IOA                    PIC X(140)   VALUE SPACES.       00037100
037200 01  SEGM-IOL                    PIC S9(4)    COMP   VALUE +4000. 00037200
037300 01  PARM-CNT                    PIC S9(8)    COMP   VALUE ZEROES.00037300
037400 01  SAVE-CNT                    PIC S9(4)    COMP   VALUE ZEROES.00037400
037500 01  PCB-CNT                     PIC S9(4)    COMP   VALUE ZEROES.00037500
037600******************************************************************00037600
037700*    DIRECT TERMINAL CONTROL & I/O AREAS                         *00037700
037800******************************************************************00037800
037900************ CURSOR REPOSITIONING CONTROL & I/O AREA *************00037900
038000 01  CURSPOSN                    PIC S9(4)    COMP   VALUE +0000. 00038000
038100 01  CURS-CTL-LEN                PIC S9(4)    COMP   VALUE +0004. 00038100
038200 01  CURSOR-CONTROL.                                              00038200
038300     05  FILLER                  PIC X        VALUE ''.          00038300
038400     05  CURSOR-ADR              PIC XX       VALUE SPACES.       00038400
038500     05  FILLER                  PIC X        VALUE ''.          00038500
038600************ SYSTEM ERROR MESSAGE CONTROL & I/O AREA *************00038600
038700 01  ERR-MSG-LEN                 PIC S9(4)    COMP   VALUE +0052. 00038700
038800 01  ERROR-MESSAGE.                                               00038800
038900     05  ERROR-TRNID             PIC X(4)     VALUE SPACES.       00038900
039000     05  FILLER           PIC X(21) VALUE ' - SYSTEM ERROR, FN=X'.00039000
039100     05  FILLER                  PIC X        VALUE QUOTE.        00039100
039200     05  FN-VALUE                PIC X(4)     VALUE SPACES.       00039200
039300     05  FILLER                  PIC X        VALUE QUOTE.        00039300
039400     05  FILLER                  PIC X(6)     VALUE ', RC=X'.     00039400
039500     05  FILLER                  PIC X        VALUE QUOTE.        00039500
039600     05  RC-VALUE                PIC X(12)    VALUE SPACES.       00039600
039700     05  FILLER                  PIC X        VALUE QUOTE.        00039700
039800     05  FILLER                  PIC X        VALUE '.'.          00039800
039900*********** TIMEOUT ERROR MESSAGE CONTROL & I/O AREA *************00039900
040000 01  TMOUT-MSG-LEN               PIC S9(4)    COMP   VALUE +0029. 00040000
040100 01  TIMEOUT-MESSAGE.                                             00040100
040200     05  TIMEOUT-TRNID           PIC X(4)     VALUE SPACES.       00040200
040300     05  FILLER       PIC X(25) VALUE ' - TERMINAL READ TIMEOUT.'.00040300
040400********** TRANSACTION EXIT MESSAGE CONTROL & I/O AREA ***********00040400
040500 01  EX-MSG-LEN                  PIC S9(4)    COMP   VALUE +0025. 00040500
040600 01  EXIT-MESSAGE.                                                00040600
040700     05  EXIT-TRNID              PIC X(4)     VALUE SPACES.       00040700
040800     05  FILLER           PIC X(21) VALUE ' - TRANSACTION ENDED.'.00040800
040900********* UPDATE INTENT ERROR MESSAGE CONTROL & I/O AREA *********00040900
041000 01  UPD-INT-LEN                 PIC S9(4)    COMP   VALUE +0032. 00041000
041100 01  UPDATE-INTENT.                                               00041100
041200     05  UPDATE-TRNID            PIC X(4)     VALUE SPACES.       00041200
041300     05  FILLER    PIC X(28) VALUE ' - UPDATE INTENT RESTRICTED.'.00041300
041400*********** SCHEDULE ERROR MESSAGE CONTROL & I/O AREA ************00041400
041500 01  SCHE-ERR-LEN                PIC S9(4)    COMP   VALUE +0098. 00041500
041600 01  SCHEDULE-ERROR.                                              00041600
041700     05  FILLER                  PIC X        VALUE ''.          00041700
041800     05  FILLER                  PIC XX       VALUE 'P1'.         00041800
041900     05  PSB-NAME                PIC X(8)     VALUE SPACES.       00041900
042000     05  FILLER                  PIC X        VALUE ''.          00042000
042100     05  FILLER                  PIC XX       VALUE 'Q/'.         00042100
042200     05  FILLER                  PIC X        VALUE ''.          00042200
042300     05  FILLER                  PIC X        VALUE '8'.          00042300
042400     05  FILLER              PIC X(18) VALUE 'SCHEDULE ERROR - X'.00042400
042500     05  FILLER                  PIC X        VALUE QUOTE.        00042500
042600     05  FC-VALUE                PIC X(2)     VALUE '00'.         00042600
042700     05  DL-VALUE                PIC X(2)     VALUE '00'.         00042700
042800     05  FILLER                  PIC X        VALUE QUOTE.        00042800
042900     05  FILLER                  PIC X        VALUE ''.          00042900
043000     05  FILLER                  PIC XX       VALUE '!*'.         00043000
043100     05  FILLER                  PIC X(55)    VALUE SPACES.       00043100
043200***************** SCHEDULING ERROR HELP MESSAGES *****************00043200
043300 01  SCH-HLP-LEN                 PIC S9(4)    COMP   VALUE +0059. 00043300
043400 01  SCHEDULE-HELP.                                               00043400
043500     05  FILLER                  PIC X        VALUE ''.          00043500
043600     05  FILLER                  PIC XX       VALUE '!*'.         00043600
043700     05  FILLER                  PIC X        VALUE ''.          00043700
043800     05  FILLER                  PIC X        VALUE '0'.          00043800
043900     05  SCHE-MESG               PIC X(54)    VALUE SPACES.       00043900
044000 01  SCHE-MESG-DATA.                                              00044000
044100     05  FILLER                  PIC X(54)    VALUE               00044100
044200         '*** DATA BASE ACCESS ERROR, OR BAD ARGUMENT PASSED ***'.00044200
044300     05  FILLER                  PIC X(54)    VALUE               00044300
044400         '***  SCHEDULE FAILED -PSB NAMED CAN NOT BE FOUND   ***'.00044400
044500     05  FILLER                  PIC X(54)    VALUE               00044500
044600         '** CALL FAILED -NOT AUTHORIZED DL/I TASK (DOS/VSE)  **'.00044600
044700     05  FILLER                  PIC X(54)    VALUE               00044700
044800         '***  SCHEDULE FAILED -A PSB IS ALREADY SCHEDULED   ***'.00044800
044900     05  FILLER                  PIC X(54)    VALUE               00044900
045000         '** CALL FAILED -CALLER LANGUAGE CONFLICT (DOS/VSE)  **'.00045000
045100     05  FILLER                  PIC X(54)    VALUE               00045100
045200         '***   SCHEDULE FAILED -PSB INITIALIZATION ERROR    ***'.00045200
045300     05  FILLER                  PIC X(54)    VALUE               00045300
045400         '** SCHEDULE FAILED -PSB IS NOT AUTHORIZED (DOS/VSE) **'.00045400
045500     05  FILLER                  PIC X(54)    VALUE               00045500
045600         '** TERMINATE FAILED -NO PSB IS CURRENTLY SCHEDULED  **'.00045600
045700     05  FILLER                  PIC X(54)    VALUE               00045700
045800         '***   CALL FAILED -NO PSB IS CURRENTLY SCHEDULED   ***'.00045800
045900     05  FILLER                  PIC X(54)    VALUE               00045900
046000         '*** DL/I IS NOT ACTIVE IN THIS CICS/VS ENVIRONMENT ***'.00046000
046100     05  FILLER                  PIC X(54)    VALUE               00046100
046200         '***           DATA BASE NOT OPEN (OS/VS)           ***'.00046200
046300     05  FILLER                  PIC X(54)    VALUE               00046300
046400         '***          DATA BASE NOT OPEN (DOS/VSE)          ***'.00046400
046500     05  FILLER                  PIC X(54)    VALUE               00046500
046600         '***           INTENT SCHEDULING CONFLICT           ***'.00046600
046700 01  FILLER  REDEFINES  SCHE-MESG-DATA.                           00046700
046800     05  SCHE-MESG-TEXT OCCURS 13 PIC X(54).                      00046800
046900****************** PRINTING IN PROGRESS MESSAGE ******************00046900
047000 01  PRT-IN-PROG-LEN             PIC S9(4)    COMP   VALUE +0059. 00047000
047100 01  PRINT-IN-PROGRESS.                                           00047100
047200     05  FILLER                  PIC X        VALUE ''.          00047200
047300     05  FILLER                  PIC XX       VALUE '!*'.         00047300
047400     05  FILLER                  PIC X        VALUE ''.          00047400
047500     05  FILLER                  PIC X        VALUE '0'.          00047500
047600     05  FILLER                  PIC X(54)    VALUE               00047600
047700         '*** QUEUED SEGMENT RETRIEVALS NOW ROUTED FOR PRINT ***'.00047700
047800************ CALL ERROR MESSAGE CONTROL & I/O AREA ***************00047800
047900 01  CALL-ERR-LEN                PIC S9(4)    COMP   VALUE +0082. 00047900
048000 01  CALL-ERROR.                                                  00048000
048100     05  FILLER                  PIC X        VALUE ''.          00048100
048200     05  FILLER                  PIC XX       VALUE 'B/'.         00048200
048300     05  FILLER                  PIC X        VALUE ''.          00048300
048400     05  FILLER                  PIC X        VALUE '8'.          00048400
048500     05  FILLER                  PIC X(14) VALUE 'CALL ERROR - X'.00048500
048600     05  FILLER                  PIC X        VALUE QUOTE.        00048600
048700     05  FC-CALL                 PIC X(2)     VALUE '00'.         00048700
048800     05  DL-CALL                 PIC X(2)     VALUE '00'.         00048800
048900     05  FILLER                  PIC X        VALUE QUOTE.        00048900
049000     05  FILLER                  PIC X(3)     VALUE SPACES.       00049000
049100     05  CALL-MESG               PIC X(54)    VALUE SPACES.       00049100
049200************ ERROR2 POINTER ARROW CONTROL & I/O AREA *************00049200
049300 01  ERR2-PTR-LEN1               PIC S9(4)    COMP   VALUE +0009. 00049300
049400 01  ERROR2-POINTER1.                                             00049400
049500     05  FILLER                  PIC X(9)     VALUE 'H20===>'.  00049500
049600 01  ERR2-PTR-LEN2               PIC S9(4)    COMP   VALUE +0017. 00049600
049700 01  ERROR2-POINTER2.                                             00049700
049800     05  FILLER                  PIC X(8)     VALUE 'H2     '.   00049800
049900     05  FILLER                  PIC X(9)     VALUE '.K0===>'.  00049900
050000 01  ERR2-PTR-LEN3               PIC S9(4)    COMP   VALUE +0017. 00050000
050100 01  ERROR2-POINTER3.                                             00050100
050200     05  FILLER                  PIC X(8)     VALUE '.K     '.   00050200
050300     05  FILLER                  PIC X(9)     VALUE '(20===>'.  00050300
050400 01  ERR2-PTR-LEN4               PIC S9(4)    COMP   VALUE +0017. 00050400
050500 01  ERROR2-POINTER4.                                             00050500
050600     05  FILLER                  PIC X(8)     VALUE '(2     '.   00050600
050700     05  FILLER                  PIC X(9)     VALUE '&K0===>'.  00050700
050800 01  ERR2-PTR-LEN                PIC S9(4)    COMP   VALUE +0017. 00050800
050900 01  ERROR2-POINTER.                                              00050900
051000     05  FILLER                  PIC X(8)     VALUE '&K     '.   00051000
051100     05  FILLER                  PIC X        VALUE ''.          00051100
051200     05  ARROW2-ADR              PIC XX       VALUE SPACES.       00051200
051300     05  FILLER                  PIC X        VALUE ''.          00051300
051400     05  FILLER                  PIC X        VALUE '8'.          00051400
051500     05  FILLER                  PIC X(4)     VALUE '===>'.       00051500
051600************ ERROR3 POINTER ARROW CONTROL & I/O AREA *************00051600
051700 01  ERR3-PTR-LEN5               PIC S9(4)    COMP   VALUE +0017. 00051700
051800 01  ERROR3-POINTER5.                                             00051800
051900     05  FILLER                  PIC X(8)     VALUE '&K     '.   00051900
052000     05  FILLER                  PIC X(9)     VALUE 'K20===>'.  00052000
052100 01  ERR3-PTR-LEN6               PIC S9(4)    COMP   VALUE +0017. 00052100
052200 01  ERROR3-POINTER6.                                             00052200
052300     05  FILLER                  PIC X(8)     VALUE 'K2     '.   00052300
052400     05  FILLER                  PIC X(9)     VALUE 'NK0===>'.  00052400
052500 01  ERR3-PTR-LEN                PIC S9(4)    COMP   VALUE +0017. 00052500
052600 01  ERROR3-POINTER.                                              00052600
052700     05  FILLER                  PIC X(8)     VALUE 'NK     '.   00052700
052800     05  FILLER                  PIC X        VALUE ''.          00052800
052900     05  ARROW3-ADR              PIC XX       VALUE SPACES.       00052900
053000     05  FILLER                  PIC X        VALUE ''.          00053000
053100     05  FILLER                  PIC X        VALUE '8'.          00053100
053200     05  FILLER                  PIC X(4)     VALUE '===>'.       00053200
053300********* DYNAMIC PCB STATUS DISPLAY CONTROL & I/O AREA **********00053300
053400 01  ST-LN-LEN                   PIC S9(4)    COMP   VALUE +0042. 00053400
053500 01  STATUS-LINE.                                                 00053500
053600     05  FILLER                  PIC X        VALUE ''.          00053600
053700     05  STATUS-ADR              PIC XX       VALUE SPACES.       00053700
053800     05  FILLER                  PIC X        VALUE ''.          00053800
053900     05  FILLER                  PIC X        VALUE '0'.          00053900
054000     05  STATUS-NUM              PIC 9(2)     VALUE ZEROES.       00054000
054100     05  FILLER                  PIC XXX      VALUE SPACES.       00054100
054200     05  STATUS-DBD              PIC X(8)     VALUE SPACES.       00054200
054300     05  FILLER                  PIC XX       VALUE SPACES.       00054300
054400     05  STATUS-OPT              PIC X(4)     VALUE SPACES.       00054400
054500     05  FILLER                  PIC XX       VALUE SPACES.       00054500
054600     05  FILLER                  PIC X        VALUE ''.          00054600
054700     05  STATUS-AT1              PIC X        VALUE '0'.          00054700
054800     05  STATUS-RET              PIC X(2)     VALUE SPACES.       00054800
054900     05  FILLER                  PIC XX       VALUE SPACES.       00054900
055000     05  FILLER                  PIC X        VALUE ''.          00055000
055100     05  STATUS-AT2              PIC X        VALUE '0'.          00055100
055200     05  FILLER                  PIC X        VALUE 'X'.          00055200
055300     05  FILLER                  PIC X        VALUE QUOTE.        00055300
055400     05  STATUS-FCV              PIC X(2)     VALUE SPACES.       00055400
055500     05  STATUS-DLV              PIC X(2)     VALUE SPACES.       00055500
055600     05  FILLER                  PIC X        VALUE QUOTE.        00055600
055700     05  FILLER                  PIC X        VALUE ''.          00055700
055800 01  STATUS-DATA.                                                 00055800
055900     05  FILLER                  PIC XX       VALUE 'GS'.         00055900
056000     05  FILLER                  PIC XX       VALUE 'H2'.         00056000
056100     05  FILLER                  PIC XX       VALUE '¢B'.         00056100
056200     05  FILLER                  PIC XX       VALUE '.K'.         00056200
056300     05  FILLER                  PIC XX       VALUE '<S'.         00056300
056400     05  FILLER                  PIC XX       VALUE '(2'.         00056400
056500     05  FILLER                  PIC XX       VALUE '|B'.         00056500
056600     05  FILLER                  PIC XX       VALUE '&K'.         00056600
056700     05  FILLER                  PIC XX       VALUE 'JS'.         00056700
056800     05  FILLER                  PIC XX       VALUE 'K2'.         00056800
056900     05  FILLER                  PIC XX       VALUE 'MB'.         00056900
057000     05  FILLER                  PIC XX       VALUE 'NK'.         00057000
057100     05  FILLER                  PIC XX       VALUE 'OS'.         00057100
057200     05  FILLER                  PIC XX       VALUE 'P2'.         00057200
057300     05  FILLER                  PIC XX       VALUE 'RB'.         00057300
057400     05  FILLER                  PIC XX       VALUE '!K'.         00057400
057500     05  FILLER                  PIC XX       VALUE 'H.'.         00057500
057600     05  FILLER                  PIC XX       VALUE 'I$'.         00057600
057700     05  FILLER                  PIC XX       VALUE '¢,'.         00057700
057800     05  FILLER                  PIC XX       VALUE '.#'.         00057800
057900     05  FILLER                  PIC XX       VALUE '(.'.         00057900
058000     05  FILLER                  PIC XX       VALUE '+$'.         00058000
058100     05  FILLER                  PIC XX       VALUE '|,'.         00058100
058200     05  FILLER                  PIC XX       VALUE '&#'.         00058200
058300     05  FILLER                  PIC XX       VALUE 'K.'.         00058300
058400     05  FILLER                  PIC XX       VALUE 'L$'.         00058400
058500     05  FILLER                  PIC XX       VALUE 'M,'.         00058500
058600     05  FILLER                  PIC XX       VALUE 'N#'.         00058600
058700     05  FILLER                  PIC XX       VALUE 'P.'.         00058700
058800     05  FILLER                  PIC XX       VALUE 'Q$'.         00058800
058900     05  FILLER                  PIC XX       VALUE 'R,'.         00058900
059000     05  FILLER                  PIC XX       VALUE '!#'.         00059000
059100 01  STATUS-TABLE  REDEFINES  STATUS-DATA.                        00059100
059200     05  STAT-POSN   OCCURS 32   PIC XX.                          00059200
059300 01  STAT-COMP-LEN               PIC S9(4)    COMP   VALUE +0098. 00059300
059400 01  STATUS-COMPLETE.                                             00059400
059500     05  FILLER                  PIC X        VALUE ''.          00059500
059600     05  FILLER                  PIC XX       VALUE '  '.         00059600
059700     05  FILLER                  PIC X        VALUE ''.          00059700
059800     05  FILLER                  PIC X        VALUE ''.          00059800
059900     05  FILLER                  PIC XX       VALUE '*0'.         00059900
060000     05  FILLER                  PIC X        VALUE ''.          00060000
060100     05  FILLER                  PIC X        VALUE '0'.          00060100
060200     05  FILLER                  PIC X(3)     VALUE 'PF:'.        00060200
060300     05  FILLER                  PIC X        VALUE ''.          00060300
060400     05  FILLER                  PIC X        VALUE '8'.          00060400
060500     05  FILLER                  PIC X(4)     VALUE '1/13'.       00060500
060600     05  FILLER                  PIC X        VALUE ''.          00060600
060700     05  FILLER                  PIC X        VALUE '0'.          00060700
060800     05  FILLER                  PIC X(6)     VALUE 'Help  '.     00060800
060900     05  FILLER                  PIC XX       VALUE SPACES.       00060900
061000     05  FILLER                  PIC X        VALUE ''.          00061000
061100     05  FILLER                  PIC X        VALUE '8'.          00061100
061200     05  FILLER                  PIC X(4)     VALUE '3/15'.       00061200
061300     05  FILLER                  PIC X        VALUE ''.          00061300
061400     05  FILLER                  PIC X        VALUE '0'.          00061400
061500     05  FILLER                  PIC X(8)     VALUE 'Return  '.   00061500
061600     05  FILLER                  PIC XX       VALUE SPACES.       00061600
061700     05  FILLER                  PIC X        VALUE ''.          00061700
061800     05  FILLER                  PIC X        VALUE '8'.          00061800
061900     05  FILLER                  PIC X(4)     VALUE '    '.       00061900
062000     05  FILLER                  PIC X        VALUE ''.          00062000
062100     05  FILLER                  PIC X        VALUE '0'.          00062100
062200     05  FILLER                  PIC X(7)     VALUE '       '.    00062200
062300     05  FILLER                  PIC XX       VALUE SPACES.       00062300
062400     05  FILLER                  PIC X        VALUE ''.          00062400
062500     05  FILLER                  PIC X        VALUE '8'.          00062500
062600     05  FILLER                  PIC X(6)     VALUE 'ENTER:'.     00062600
062700     05  FILLER                  PIC X        VALUE ''.          00062700
062800     05  FILLER                  PIC X        VALUE '0'.          00062800
062900     05  FILLER                  PIC X(7)     VALUE 'Proceed'.    00062900
063000     05  FILLER                  PIC XX       VALUE SPACES.       00063000
063100     05  FILLER                  PIC X        VALUE ''.          00063100
063200     05  FILLER                  PIC X        VALUE '8'.          00063200
063300     05  FILLER                  PIC X(6)     VALUE 'CLEAR:'.     00063300
063400     05  FILLER                  PIC X        VALUE ''.          00063400
063500     05  FILLER                  PIC X        VALUE '0'.          00063500
063600     05  FILLER                  PIC X(6)     VALUE 'Return'.     00063600
063700****************** 3270 SCREEN BUFFER ADDRESSES ******************00063700
063800 01  BUFAD-DATA.                                                  00063800
063900     05 FILLER PIC X(32) VALUE '   A B C D E F G H I ¢ . < ( + |'.00063900
064000     05 FILLER PIC X(32) VALUE ' & J K L M N O P Q R ! $ * ) ; ¬'.00064000
064100     05 FILLER PIC X(32) VALUE ' - / S T U V W X Y Z ¦ , % _ > ?'.00064100
064200     05 FILLER PIC X(27) VALUE ' 0 1 2 3 4 5 6 7 8 9 : # @ '.     00064200
064300     05 FILLER PIC X     VALUE QUOTE.                             00064300
064400     05 FILLER PIC X(4)  VALUE ' = "'.                            00064400
064500     05 FILLER PIC X(32) VALUE 'A AAABACADAEAFAGAHAIA¢A.A<A(A+A|'.00064500
064600     05 FILLER PIC X(32) VALUE 'A&AJAKALAMANAOAPAQARA!A$A*A)A;A¬'.00064600
064700     05 FILLER PIC X(32) VALUE 'A-A/ASATAUAVAWAXAYAZA¦A,A%A_A>A?'.00064700
064800     05 FILLER PIC X(27) VALUE 'A0A1A2A3A4A5A6A7A8A9A:A#A@A'.     00064800
064900     05 FILLER PIC X     VALUE QUOTE.                             00064900
065000     05 FILLER PIC X(4)  VALUE 'A=A"'.                            00065000
065100     05 FILLER PIC X(32) VALUE 'B BABBBCBDBEBFBGBHBIB¢B.B<B(B+B|'.00065100
065200     05 FILLER PIC X(32) VALUE 'B&BJBKBLBMBNBOBPBQBRB!B$B*B)B;B¬'.00065200
065300     05 FILLER PIC X(32) VALUE 'B-B/BSBTBUBVBWBXBYBZB¦B,B%B_B>B?'.00065300
065400     05 FILLER PIC X(27) VALUE 'B0B1B2B3B4B5B6B7B8B9B:B#B@B'.     00065400
065500     05 FILLER PIC X     VALUE QUOTE.                             00065500
065600     05 FILLER PIC X(4)  VALUE 'B=B"'.                            00065600
065700     05 FILLER PIC X(32) VALUE 'C CACBCCCDCECFCGCHCIC¢C.C<C(C+C|'.00065700
065800     05 FILLER PIC X(32) VALUE 'C&CJCKCLCMCNCOCPCQCRC!C$C*C)C;C¬'.00065800
065900     05 FILLER PIC X(32) VALUE 'C-C/CSCTCUCVCWCXCYCZC¦C,C%C_C>C?'.00065900
066000     05 FILLER PIC X(27) VALUE 'C0C1C2C3C4C5C6C7C8C9C:C#C@C'.     00066000
066100     05 FILLER PIC X     VALUE QUOTE.                             00066100
066200     05 FILLER PIC X(4)  VALUE 'C=C"'.                            00066200
066300     05 FILLER PIC X(32) VALUE 'D DADBDCDDDEDFDGDHDID¢D.D<D(D+D|'.00066300
066400     05 FILLER PIC X(32) VALUE 'D&DJDKDLDMDNDODPDQDRD!D$D*D)D;D¬'.00066400
066500     05 FILLER PIC X(32) VALUE 'D-D/DSDTDUDVDWDXDYDZD¦D,D%D_D>D?'.00066500
066600     05 FILLER PIC X(27) VALUE 'D0D1D2D3D4D5D6D7D8D9D:D#D@D'.     00066600
066700     05 FILLER PIC X     VALUE QUOTE.                             00066700
066800     05 FILLER PIC X(4)  VALUE 'D=D"'.                            00066800
066900     05 FILLER PIC X(32) VALUE 'E EAEBECEDEEEFEGEHEIE¢E.E<E(E+E|'.00066900
067000     05 FILLER PIC X(32) VALUE 'E&EJEKELEMENEOEPEQERE!E$E*E)E;E¬'.00067000
067100     05 FILLER PIC X(32) VALUE 'E-E/ESETEUEVEWEXEYEZE¦E,E%E_E>E?'.00067100
067200     05 FILLER PIC X(27) VALUE 'E0E1E2E3E4E5E6E7E8E9E:E#E@E'.     00067200
067300     05 FILLER PIC X     VALUE QUOTE.                             00067300
067400     05 FILLER PIC X(4)  VALUE 'E=E"'.                            00067400
067500     05 FILLER PIC X(32) VALUE 'F FAFBFCFDFEFFFGFHFIF¢F.F<F(F+F|'.00067500
067600     05 FILLER PIC X(32) VALUE 'F&FJFKFLFMFNFOFPFQFRF!F$F*F)F;F¬'.00067600
067700     05 FILLER PIC X(32) VALUE 'F-F/FSFTFUFVFWFXFYFZF¦F,F%F_F>F?'.00067700
067800     05 FILLER PIC X(27) VALUE 'F0F1F2F3F4F5F6F7F8F9F:F#F@F'.     00067800
067900     05 FILLER PIC X     VALUE QUOTE.                             00067900
068000     05 FILLER PIC X(4)  VALUE 'F=F"'.                            00068000
068100     05 FILLER PIC X(32) VALUE 'G GAGBGCGDGEGFGGGHGIG¢G.G<G(G+G|'.00068100
068200     05 FILLER PIC X(32) VALUE 'G&GJGKGLGMGNGOGPGQGRG!G$G*G)G;G¬'.00068200
068300     05 FILLER PIC X(32) VALUE 'G-G/GSGTGUGVGWGXGYGZG¦G,G%G_G>G?'.00068300
068400     05 FILLER PIC X(27) VALUE 'G0G1G2G3G4G5G6G7G8G9G:G#G@G'.     00068400
068500     05 FILLER PIC X     VALUE QUOTE.                             00068500
068600     05 FILLER PIC X(4)  VALUE 'G=G"'.                            00068600
068700     05 FILLER PIC X(32) VALUE 'H HAHBHCHDHEHFHGHHHIH¢H.H<H(H+H|'.00068700
068800     05 FILLER PIC X(32) VALUE 'H&HJHKHLHMHNHOHPHQHRH!H$H*H)H;H¬'.00068800
068900     05 FILLER PIC X(32) VALUE 'H-H/HSHTHUHVHWHXHYHZH¦H,H%H_H>H?'.00068900
069000     05 FILLER PIC X(27) VALUE 'H0H1H2H3H4H5H6H7H8H9H:H#H@H'.     00069000
069100     05 FILLER PIC X     VALUE QUOTE.                             00069100
069200     05 FILLER PIC X(4)  VALUE 'H=H"'.                            00069200
069300     05 FILLER PIC X(32) VALUE 'I IAIBICIDIEIFIGIHIII¢I.I<I(I+I|'.00069300
069400     05 FILLER PIC X(32) VALUE 'I&IJIKILIMINIOIPIQIRI!I$I*I)I;I¬'.00069400
069500     05 FILLER PIC X(32) VALUE 'I-I/ISITIUIVIWIXIYIZI¦I,I%I_I>I?'.00069500
069600     05 FILLER PIC X(27) VALUE 'I0I1I2I3I4I5I6I7I8I9I:I#I@I'.     00069600
069700     05 FILLER PIC X     VALUE QUOTE.                             00069700
069800     05 FILLER PIC X(4)  VALUE 'I=I"'.                            00069800
069900     05 FILLER PIC X(32) VALUE '¢ ¢A¢B¢C¢D¢E¢F¢G¢H¢I¢¢¢.¢<¢(¢+¢|'.00069900
070000     05 FILLER PIC X(32) VALUE '¢&¢J¢K¢L¢M¢N¢O¢P¢Q¢R¢!¢$¢*¢)¢;¢¬'.00070000
070100     05 FILLER PIC X(32) VALUE '¢-¢/¢S¢T¢U¢V¢W¢X¢Y¢Z¢¦¢,¢%¢_¢>¢?'.00070100
070200     05 FILLER PIC X(27) VALUE '¢0¢1¢2¢3¢4¢5¢6¢7¢8¢9¢:¢#¢@¢'.     00070200
070300     05 FILLER PIC X     VALUE QUOTE.                             00070300
070400     05 FILLER PIC X(4)  VALUE '¢=¢"'.                            00070400
070500     05 FILLER PIC X(32) VALUE '. .A.B.C.D.E.F.G.H.I.¢...<.(.+.|'.00070500
070600     05 FILLER PIC X(32) VALUE '.&.J.K.L.M.N.O.P.Q.R.!.$.*.).;.¬'.00070600
070700     05 FILLER PIC X(32) VALUE '.-./.S.T.U.V.W.X.Y.Z.¦.,.%._.>.?'.00070700
070800     05 FILLER PIC X(27) VALUE '.0.1.2.3.4.5.6.7.8.9.:.#.@.'.     00070800
070900     05 FILLER PIC X     VALUE QUOTE.                             00070900
071000     05 FILLER PIC X(4)  VALUE '.=."'.                            00071000
071100     05 FILLER PIC X(32) VALUE '< <A<B<C<D<E<F<G<H<I<¢<.<<<(<+<|'.00071100
071200     05 FILLER PIC X(32) VALUE '<&<J<K<L<M<N<O<P<Q<R<!<$<*<)<;<¬'.00071200
071300     05 FILLER PIC X(32) VALUE '<-</<S<T<U<V<W<X<Y<Z<¦<,<%<_<><?'.00071300
071400     05 FILLER PIC X(27) VALUE '<0<1<2<3<4<5<6<7<8<9<:<#<@<'.     00071400
071500     05 FILLER PIC X     VALUE QUOTE.                             00071500
071600     05 FILLER PIC X(4)  VALUE '<=<"'.                            00071600
071700     05 FILLER PIC X(32) VALUE '( (A(B(C(D(E(F(G(H(I(¢(.(<(((+(|'.00071700
071800     05 FILLER PIC X(32) VALUE '(&(J(K(L(M(N(O(P(Q(R(!($(*()(;(¬'.00071800
071900     05 FILLER PIC X(32) VALUE '(-(/(S(T(U(V(W(X(Y(Z(¦(,(%(_(>(?'.00071900
072000     05 FILLER PIC X(27) VALUE '(0(1(2(3(4(5(6(7(8(9(:(#(@('.     00072000
072100     05 FILLER PIC X     VALUE QUOTE.                             00072100
072200     05 FILLER PIC X(4)  VALUE '(=("'.                            00072200
072300     05 FILLER PIC X(32) VALUE '+ +A+B+C+D+E+F+G+H+I+¢+.+<+(+++|'.00072300
072400     05 FILLER PIC X(32) VALUE '+&+J+K+L+M+N+O+P+Q+R+!+$+*+)+;+¬'.00072400
072500     05 FILLER PIC X(32) VALUE '+-+/+S+T+U+V+W+X+Y+Z+¦+,+%+_+>+?'.00072500
072600     05 FILLER PIC X(27) VALUE '+0+1+2+3+4+5+6+7+8+9+:+#+@+'.     00072600
072700     05 FILLER PIC X     VALUE QUOTE.                             00072700
072800     05 FILLER PIC X(4)  VALUE '+=+"'.                            00072800
072900     05 FILLER PIC X(32) VALUE '| |A|B|C|D|E|F|G|H|I|¢|.|<|(|+||'.00072900
073000     05 FILLER PIC X(32) VALUE '|&|J|K|L|M|N|O|P|Q|R|!|$|*|)|;|¬'.00073000
073100     05 FILLER PIC X(32) VALUE '|-|/|S|T|U|V|W|X|Y|Z|¦|,|%|_|>|?'.00073100
073200     05 FILLER PIC X(27) VALUE '|0|1|2|3|4|5|6|7|8|9|:|#|@|'.     00073200
073300     05 FILLER PIC X     VALUE QUOTE.                             00073300
073400     05 FILLER PIC X(4)  VALUE '|=|"'.                            00073400
073500     05 FILLER PIC X(32) VALUE '& &A&B&C&D&E&F&G&H&I&¢&.&<&(&+&|'.00073500
073600     05 FILLER PIC X(32) VALUE '&&&J&K&L&M&N&O&P&Q&R&!&$&*&)&;&¬'.00073600
073700     05 FILLER PIC X(32) VALUE '&-&/&S&T&U&V&W&X&Y&Z&¦&,&%&_&>&?'.00073700
073800     05 FILLER PIC X(27) VALUE '&0&1&2&3&4&5&6&7&8&9&:&#&@&'.     00073800
073900     05 FILLER PIC X     VALUE QUOTE.                             00073900
074000     05 FILLER PIC X(4)  VALUE '&=&"'.                            00074000
074100     05 FILLER PIC X(32) VALUE 'J JAJBJCJDJEJFJGJHJIJ¢J.J<J(J+J|'.00074100
074200     05 FILLER PIC X(32) VALUE 'J&JJJKJLJMJNJOJPJQJRJ!J$J*J)J;J¬'.00074200
074300     05 FILLER PIC X(32) VALUE 'J-J/JSJTJUJVJWJXJYJZJ¦J,J%J_J>J?'.00074300
074400     05 FILLER PIC X(27) VALUE 'J0J1J2J3J4J5J6J7J8J9J:J#J@J'.     00074400
074500     05 FILLER PIC X     VALUE QUOTE.                             00074500
074600     05 FILLER PIC X(4)  VALUE 'J=J"'.                            00074600
074700     05 FILLER PIC X(32) VALUE 'K KAKBKCKDKEKFKGKHKIK¢K.K<K(K+K|'.00074700
074800     05 FILLER PIC X(32) VALUE 'K&KJKKKLKMKNKOKPKQKRK!K$K*K)K;K¬'.00074800
074900     05 FILLER PIC X(32) VALUE 'K-K/KSKTKUKVKWKXKYKZK¦K,K%K_K>K?'.00074900
075000     05 FILLER PIC X(27) VALUE 'K0K1K2K3K4K5K6K7K8K9K:K#K@K'.     00075000
075100     05 FILLER PIC X     VALUE QUOTE.                             00075100
075200     05 FILLER PIC X(4)  VALUE 'K=K"'.                            00075200
075300     05 FILLER PIC X(32) VALUE 'L LALBLCLDLELFLGLHLIL¢L.L<L(L+L|'.00075300
075400     05 FILLER PIC X(32) VALUE 'L&LJLKLLLMLNLOLPLQLRL!L$L*L)L;L¬'.00075400
075500     05 FILLER PIC X(32) VALUE 'L-L/LSLTLULVLWLXLYLZL¦L,L%L_L>L?'.00075500
075600     05 FILLER PIC X(27) VALUE 'L0L1L2L3L4L5L6L7L8L9L:L#L@L'.     00075600
075700     05 FILLER PIC X     VALUE QUOTE.                             00075700
075800     05 FILLER PIC X(4)  VALUE 'L=L"'.                            00075800
075900     05 FILLER PIC X(32) VALUE 'M MAMBMCMDMEMFMGMHMIM¢M.M<M(M+M|'.00075900
076000     05 FILLER PIC X(32) VALUE 'M&MJMKMLMMMNMOMPMQMRM!M$M*M)M;M¬'.00076000
076100     05 FILLER PIC X(32) VALUE 'M-M/MSMTMUMVMWMXMYMZM¦M,M%M_M>M?'.00076100
076200     05 FILLER PIC X(27) VALUE 'M0M1M2M3M4M5M6M7M8M9M:M#M@M'.     00076200
076300     05 FILLER PIC X     VALUE QUOTE.                             00076300
076400     05 FILLER PIC X(4)  VALUE 'M=M"'.                            00076400
076500     05 FILLER PIC X(32) VALUE 'N NANBNCNDNENFNGNHNIN¢N.N<N(N+N|'.00076500
076600     05 FILLER PIC X(32) VALUE 'N&NJNKNLNMNNNONPNQNRN!N$N*N)N;N¬'.00076600
076700     05 FILLER PIC X(32) VALUE 'N-N/NSNTNUNVNWNXNYNZN¦N,N%N_N>N?'.00076700
076800     05 FILLER PIC X(27) VALUE 'N0N1N2N3N4N5N6N7N8N9N:N#N@N'.     00076800
076900     05 FILLER PIC X     VALUE QUOTE.                             00076900
077000     05 FILLER PIC X(4)  VALUE 'N=N"'.                            00077000
077100     05 FILLER PIC X(32) VALUE 'O OAOBOCODOEOFOGOHOIO¢O.O<O(O+O|'.00077100
077200     05 FILLER PIC X(32) VALUE 'O&OJOKOLOMONOOOPOQORO!O$O*O)O;O¬'.00077200
077300     05 FILLER PIC X(32) VALUE 'O-O/OSOTOUOVOWOXOYOZO¦O,O%O_O>O?'.00077300
077400     05 FILLER PIC X(27) VALUE 'O0O1O2O3O4O5O6O7O8O9O:O#O@O'.     00077400
077500     05 FILLER PIC X     VALUE QUOTE.                             00077500
077600     05 FILLER PIC X(4)  VALUE 'O=O"'.                            00077600
077700     05 FILLER PIC X(32) VALUE 'P PAPBPCPDPEPFPGPHPIP¢P.P<P(P+P|'.00077700
077800     05 FILLER PIC X(32) VALUE 'P&PJPKPLPMPNPOPPPQPRP!P$P*P)P;P¬'.00077800
077900     05 FILLER PIC X(32) VALUE 'P-P/PSPTPUPVPWPXPYPZP¦P,P%P_P>P?'.00077900
078000     05 FILLER PIC X(27) VALUE 'P0P1P2P3P4P5P6P7P8P9P:P#P@P'.     00078000
078100     05 FILLER PIC X     VALUE QUOTE.                             00078100
078200     05 FILLER PIC X(4)  VALUE 'P=P"'.                            00078200
078300     05 FILLER PIC X(32) VALUE 'Q QAQBQCQDQEQFQGQHQIQ¢Q.Q<Q(Q+Q|'.00078300
078400     05 FILLER PIC X(32) VALUE 'Q&QJQKQLQMQNQOQPQQQRQ!Q$Q*Q)Q;Q¬'.00078400
078500     05 FILLER PIC X(32) VALUE 'Q-Q/QSQTQUQVQWQXQYQZQ¦Q,Q%Q_Q>Q?'.00078500
078600     05 FILLER PIC X(27) VALUE 'Q0Q1Q2Q3Q4Q5Q6Q7Q8Q9Q:Q#Q@Q'.     00078600
078700     05 FILLER PIC X     VALUE QUOTE.                             00078700
078800     05 FILLER PIC X(4)  VALUE 'Q=Q"'.                            00078800
078900     05 FILLER PIC X(32) VALUE 'R RARBRCRDRERFRGRHRIR¢R.R<R(R+R|'.00078900
079000     05 FILLER PIC X(32) VALUE 'R&RJRKRLRMRNRORPRQRRR!R$R*R)R;R¬'.00079000
079100     05 FILLER PIC X(32) VALUE 'R-R/RSRTRURVRWRXRYRZR¦R,R%R_R>R?'.00079100
079200     05 FILLER PIC X(27) VALUE 'R0R1R2R3R4R5R6R7R8R9R:R#R@R'.     00079200
079300     05 FILLER PIC X     VALUE QUOTE.                             00079300
079400     05 FILLER PIC X(4)  VALUE 'R=R"'.                            00079400
079500     05 FILLER PIC X(32) VALUE '! !A!B!C!D!E!F!G!H!I!¢!.!<!(!+!|'.00079500
079600     05 FILLER PIC X(32) VALUE '!&!J!K!L!M!N!O!P!Q!R!!!$!*!)!;!¬'.00079600
079700     05 FILLER PIC X(32) VALUE '!-!/!S!T!U!V!W!X!Y!Z!¦!,!%!_!>!?'.00079700
079800     05 FILLER PIC X(27) VALUE '!0!1!2!3!4!5!6!7!8!9!:!#!@!'.     00079800
079900     05 FILLER PIC X     VALUE QUOTE.                             00079900
080000     05 FILLER PIC X(4)  VALUE '!=!"'.                            00080000
080100     05 FILLER PIC X(32) VALUE '$ $A$B$C$D$E$F$G$H$I$¢$.$<$($+$|'.00080100
080200     05 FILLER PIC X(32) VALUE '$&$J$K$L$M$N$O$P$Q$R$!$$$*$)$;$¬'.00080200
080300     05 FILLER PIC X(32) VALUE '$-$/$S$T$U$V$W$X$Y$Z$¦$,$%$_$>$?'.00080300
080400     05 FILLER PIC X(27) VALUE '$0$1$2$3$4$5$6$7$8$9$:$#$@$'.     00080400
080500     05 FILLER PIC X     VALUE QUOTE.                             00080500
080600     05 FILLER PIC X(4)  VALUE '$=$"'.                            00080600
080700     05 FILLER PIC X(32) VALUE '* *A*B*C*D*E*F*G*H*I*¢*.*<*(*+*|'.00080700
080800     05 FILLER PIC X(32) VALUE '*&*J*K*L*M*N*O*P*Q*R*!*$***)*;*¬'.00080800
080900     05 FILLER PIC X(32) VALUE '*-*/*S*T*U*V*W*X*Y*Z*¦*,*%*_*>*?'.00080900
081000     05 FILLER PIC X(27) VALUE '*0*1*2*3*4*5*6*7*8*9*:*#*@*'.     00081000
081100     05 FILLER PIC X     VALUE QUOTE.                             00081100
081200     05 FILLER PIC X(4)  VALUE '*=*"'.                            00081200
081300     05 FILLER PIC X(32) VALUE ') )A)B)C)D)E)F)G)H)I)¢).)<)()+)|'.00081300
081400     05 FILLER PIC X(32) VALUE ')&)J)K)L)M)N)O)P)Q)R)!)$)*)));)¬'.00081400
081500     05 FILLER PIC X(32) VALUE ')-)/)S)T)U)V)W)X)Y)Z)¦),)%)_)>)?'.00081500
081600     05 FILLER PIC X(27) VALUE ')0)1)2)3)4)5)6)7)8)9):)#)@)'.     00081600
081700     05 FILLER PIC X     VALUE QUOTE.                             00081700
081800     05 FILLER PIC X(4)  VALUE ')=)"'.                            00081800
081900 01  BUFAD-TABLE  REDEFINES  BUFAD-DATA.                          00081900
082000     05  FILLER      OCCURS 24.                                   00082000
082100         10  SCRBUFAD OCCURS 80  PIC XX.                          00082100
082200 01  RMBAD-TABLE  REDEFINES  BUFAD-DATA.                          00082200
082300     05  SCRRMBAD    OCCURS 1920 PIC XX.                          00082300
082400******************************************************************00082400
082500*    BMS TERMINAL CONTROL AREAS                                  *00082500
082600******************************************************************00082600
082700 01  DLITMS0                     PIC X(8)     VALUE 'DLITMS0 '.   00082700
082800 01  SCHEMAP                     PIC X(8)     VALUE 'SCHEMAP '.   00082800
082900 01  PCBSMAP                     PIC X(8)     VALUE 'PCBSMAP '.   00082900
083000 01  PARMMAP                     PIC X(8)     VALUE 'PARMMAP '.   00083000
083100 01  DSPLMAP                     PIC X(8)     VALUE 'DSPLMAP '.   00083100
083200 01  SCHEMAP-MWA                 PIC S9(4)    COMP   VALUE +0028. 00083200
083300 01  PCBSMAP-MWA                 PIC S9(4)    COMP   VALUE +2055. 00083300
083400 01  PARMMAP-MWA                 PIC S9(4)    COMP   VALUE +0808. 00083400
083500 01  DSPLMAP-MWA                 PIC S9(4)    COMP   VALUE +1421. 00083500
083600 01  DLITMS1                     PIC X(8)     VALUE 'DLITMS1 '.   00083600
083700 01  HELP100                     PIC X(8)     VALUE 'HELP100 '.   00083700
083800 01  HELP200                     PIC X(8)     VALUE 'HELP200 '.   00083800
083900 01  HELP201                     PIC X(8)     VALUE 'HELP201 '.   00083900
084000 01  HELP300                     PIC X(8)     VALUE 'HELP300 '.   00084000
084100 01  HELP301                     PIC X(8)     VALUE 'HELP301 '.   00084100
084200 01  HELP302                     PIC X(8)     VALUE 'HELP302 '.   00084200
084300 01  EROR303                     PIC X(8)     VALUE 'EROR303 '.   00084300
084400 01  EROR304                     PIC X(8)     VALUE 'EROR304 '.   00084400
084500 01  EROR305                     PIC X(8)     VALUE 'EROR305 '.   00084500
084600 01  HELP400                     PIC X(8)     VALUE 'HELP400 '.   00084600
084700 01  HELP401                     PIC X(8)     VALUE 'HELP401 '.   00084700
084800 01  HELP402                     PIC X(8)     VALUE 'HELP402 '.   00084800
084900 01  HELP403                     PIC X(8)     VALUE 'HELP403 '.   00084900
085000 01  EROR404                     PIC X(8)     VALUE 'EROR404 '.   00085000
085100 01  DLITMS2                     PIC X(8)     VALUE 'DLITMS2 '.   00085100
085200 01  HELP4XX.                                                     00085200
085300     05  FILLER                  PIC X(5)     VALUE 'HELP4'.      00085300
085400     05  XX-CODE                 PIC X(3)     VALUE '99 '.        00085400
085500******************* 3270 ATTENTION IDENTIFIERS *******************00085500
085600 01 DFHAID COPY DFHAID SUPPRESS.                                  00085600
085700**************** 3270 FIELD ATTRIBUTE CHARACTERS *****************00085700
085800 01  FLDATTRB.                                                    00085800
085900     05  FLDUNPRO  PIC X  VALUE ' '.                              00085900
086000*                                     ATTRB=(UNPROT,NORM)         00086000
086100     05  FLDUNNUM  PIC X  VALUE '&'.                              00086100
086200*                                     ATTRB=(UNPROT,NORM,NUM)     00086200
086300     05  FLDUNFST  PIC X  VALUE 'A'.                              00086300
086400*                                     ATTRB=(UNPROT,NORM,FSET)    00086400
086500     05  FLDUNNMF  PIC X  VALUE 'J'.                              00086500
086600*                                     ATTRB=(UNPROT,NORM,NUM,FSET)00086600
086700     05  FLDUNBRT  PIC X  VALUE 'H'.                              00086700
086800*                                     ATTRB=(UNPROT,BRT)          00086800
086900     05  FLDUNBRN  PIC X  VALUE 'I'.                              00086900
087000*                                     ATTRB=(UNPROT,BRT,NUM)      00087000
087100     05  FLDUNBRF  PIC X  VALUE 'Q'.                              00087100
087200*                                     ATTRB=(UNPROT,BRT,FSET)     00087200
087300     05  FLDUNBNF  PIC X  VALUE 'R'.                              00087300
087400*                                     ATTRB=(UNPROT,BRT,NUM,FSET) 00087400
087500     05  FLDUNDRK  PIC X  VALUE '<'.                              00087500
087600*                                     ATTRB=(UNPROT,DRK)          00087600
087700     05  FLDUNDKN  PIC X  VALUE '('.                              00087700
087800*                                     ATTRB=(UNPROT,DRK,NUM)      00087800
087900     05  FLDUNDKF  PIC X  VALUE '*'.                              00087900
088000*                                     ATTRB=(UNPROT,DRK,FSET)     00088000
088100     05  FLDUNDNF  PIC X  VALUE ')'.                              00088100
088200*                                     ATTRB=(UNPROT,DRK,NUM,FSET) 00088200
088300     05  FLDASKIP  PIC X  VALUE '0'.                              00088300
088400*                                     ATTRB=(ASKIP,NORM)          00088400
088500     05  FLDASFST  PIC X  VALUE '1'.                              00088500
088600*                                     ATTRB=(ASKIP,NORM,FSET)     00088600
088700     05  FLDASBRT  PIC X  VALUE '8'.                              00088700
088800*                                     ATTRB=(ASKIP,BRT)           00088800
088900     05  FLDASBRF  PIC X  VALUE '9'.                              00088900
089000*                                     ATTRB=(ASKIP,BRT,FSET)      00089000
089100     05  FLDASDRK  PIC X  VALUE '@'.                              00089100
089200*                                     ATTRB=(ASKIP,DRK)           00089200
089300     05  FLDASDKF  PIC X  VALUE QUOTE.                            00089300
089400*                                     ATTRB=(ASKIP,DRK,FSET)      00089400
089500***************** 3270 WRITE CONTROL CHARACTERS ******************00089500
089600 01  WRTCHARS.                                                    00089600
089700     05  WRTLKFST  PIC X  VALUE ' '.                              00089700
089800*                                     X'40'=LEAVEKB FSET          00089800
089900     05  WRTLKFRS  PIC X  VALUE 'A'.                              00089900
090000*                                     X'C1'=LEAVEKB FRSET         00090000
090100     05  WRTFKFST  PIC X  VALUE 'B'.                              00090100
090200*                                     X'C2'=FREEKB  FSET          00090200
090300     05  WRTFKFRS  PIC X  VALUE 'C'.                              00090300
090400*                                     X'C3'=FREEKB  FRSET         00090400
090500     05  WRTLKFSA  PIC X  VALUE 'D'.                              00090500
090600*                                     X'C4'=LEAVEKB FSET  ALARM   00090600
090700     05  WRTLKFRA  PIC X  VALUE 'E'.                              00090700
090800*                                     X'C5'=LEAVEKB FRSET ALARM   00090800
090900     05  WRTFKFSA  PIC X  VALUE 'F'.                              00090900
091000*                                     X'C6'=FREEKB  FSET  ALARM   00091000
091100     05  WRTFKFRA  PIC X  VALUE 'G'.                              00091100
091200*                                     X'C7'=FREEKB  FRSET ALARM   00091200
091300/*****************************************************************00091300
091400*                                                                *00091400
091500*    LINKAGE SECTION                                             *00091500
091600*                                                                *00091600
091700******************************************************************00091700
091800 LINKAGE SECTION.                                                 00091800
091900******************************************************************00091900
092000*    BASE LOCATOR FOR LINKAGE                                    *00092000
092100******************************************************************00092100
092200 01  DFHBLLDS SYNCHRONIZED.                                       00092200
092300     05  DFHBLLDS-PTR            PIC S9(8)    COMP.               00092300
092400     05  SCHEMAP-PTR             PIC S9(8)    COMP.               00092400
092500     05  PCBSMAP-PTR             PIC S9(8)    COMP.               00092500
092600     05  PARMMAP-PTR             PIC S9(8)    COMP.               00092600
092700     05  DSPLMAP-PTR             PIC S9(8)    COMP.               00092700
092800     05  DLIUIB-PTR              PIC S9(8)    COMP.               00092800
092900     05  PCB-PTRS-PTR            PIC S9(8)    COMP.               00092900
093000     05  PCB-MASK-PTR            PIC S9(8)    COMP.               00093000
093100     05  SEGM-IOA-PTR            PIC S9(8)    COMP.               00093100
093200******************************************************************00093200
093300*    TERMINAL I/O AREAS                                          *00093300
093400******************************************************************00093400
093500 01  SCHEMAPI COPY DLITMS0.                                       00093500
093600 01  DSPLMAPX  REDEFINES  DSPLMAPO.                               00093600
093700     05  FILLER                  PIC X(717).                      00093700
093800     05  SEG-LINE    OCCURS 8.                                    00093800
093900         10  FILLER              PIC X(3).                        00093900
094000         10  HEXOFSI.                                             00094000
094100             15  HEXOFFO OCCURS 3 PIC XX.                         00094100
094200         10  FILLER  OCCURS 4.                                    00094200
094300             15  HEXWRDL         PIC S9(4)    COMP.               00094300
094400             15  HEXWRDA         PIC X.                           00094400
094500             15  HEXWRDO         PIC X(8).                        00094500
094600         10  FILLER              PIC X(3).                        00094600
094700         10  ASTER1O             PIC X.                           00094700
094800         10  CHDSPLL             PIC S9(4)    COMP.               00094800
094900         10  CHDSPLA             PIC X.                           00094900
095000         10  CHDSPLO.                                             00095000
095100             15  CBYTESO OCCURS 16 PIC X.                         00095100
095200         10  FILLER              PIC X(3).                        00095200
095300         10  ASTER2O             PIC X.                           00095300
095400         10  FILLER              PIC X(3).                        00095400
095500         10  OFFSETI.                                             00095500
095600             15  OFFSETO         PIC 9(5).                        00095600
095700******************************************************************00095700
095800*    DL/I USER INTERFACE BLOCK                                   *00095800
095900******************************************************************00095900
096000 01  DLIUIB COPY DLIUIB SUPPRESS.                                 00096000
096100******************************************************************00096100
096200*    DL/I PCB POINTERS                                           *00096200
096300******************************************************************00096300
096400 01  PCB-PTRS.                                                    00096400
096500     05  PCB-PTR     OCCURS 32   PIC S9(8)    COMP.               00096500
096600 01  FILLER  REDEFINES  PCB-PTRS.                                 00096600
096700     05  FILLER      OCCURS 32.                                   00096700
096800         10  PCB-PTR-BYTE1       PIC X.                           00096800
096900         10  FILLER              PIC XXX.                         00096900
097000******************************************************************00097000
097100*    DL/I PROGRAM COMMUNICATION BLOCK                            *00097100
097200******************************************************************00097200
097300 01  PCB-MASK.                                                    00097300
097400     05  DBD-NAME                PIC X(8).                        00097400
097500     05  LVL-NUMB                PIC XX.                          00097500
097600     05  RET-CODE                PIC XX.                          00097600
097700     05  PROC-OPT.                                                00097700
097800         10  PROC-OPT1           PIC X.                           00097800
097900         10  PROC-OPT2           PIC X.                           00097900
098000         10  PROC-OPT3           PIC X.                           00098000
098100         10  PROC-OPT4           PIC X.                           00098100
098200     05  FILLER                  PIC S9(8)    COMP.               00098200
098300     05  SEG-NAME                PIC X(8).                        00098300
098400     05  KFB-LENG                PIC S9(8)    COMP.               00098400
098500     05  SEN-SEGM                PIC S9(8)    COMP.               00098500
098600     05  KFB-AREA                PIC X(256).                      00098600
098700******************************************************************00098700
098800*    DL/I SEGMENT I/O AREA                                       *00098800
098900******************************************************************00098900
099000 01  SEGM-IOA.                                                    00099000
099100     05  SEG-BYTE    OCCURS 4000 PIC X.                           00099100
099200 01  FILLER  REDEFINES  SEGM-IOA.                                 00099200
099300     05  SEG-PORTION OCCURS 250.                                  00099300
099400         10  SEG-SUBPORT OCCURS 16 PIC X.                         00099400
099500/*****************************************************************00099500
099600*                                                                *00099600
099700*    PROCEDURE DIVISION                                          *00099700
099800*                                                                *00099800
099900******************************************************************00099900
100000 PROCEDURE DIVISION.                                              00100000
100100******************************************************************00100100
100200*    HOUSEKEEPING                                                *00100200
100300******************************************************************00100300
100400     SERVICE  RELOAD   DFHBLLDS.                                  00100400
100500*                                                                 00100500
100600     IF EIBTRNID = 'DLIP' OR 'DLUP'                               00100600
100700         MOVE PRINT-TRAN TO QUEUE-TRAN                            00100700
100800         MOVE EIBTASKN TO QUEUE-TASK                              00100800
100900         EXEC CICS DELETEQ TS                                     00100900
101000                   QUEUE(TSDLIQUE)                                00101000
101100                   NOHANDLE                                       00101100
101200                   END-EXEC.                                      00101200
101300*                                                                 00101300
101400     EXEC CICS HANDLE CONDITION                                   00101400
101500               MAPFAIL(B70-SEND-MAPONLY)                          00101500
101600               ERROR(A10-SEND-ERRORS)                             00101600
101700               END-EXEC.                                          00101700
101800*                                                                 00101800
101900     EXEC CICS HANDLE ABEND                                       00101900
102000               LABEL(A20-ABEND-ROUTINE)                           00102000
102100               END-EXEC.                                          00102100
102200*                                                                 00102200
102300****** MUST ACQUIRE MY OWN STORAGE FOR INITIAL MAP OUTPUTS *******00102300
102400     EXEC CICS GETMAIN                                            00102400
102500               SET(SCHEMAP-PTR)                                   00102500
102600               LENGTH(SCHEMAP-MWA)                                00102600
102700               INITIMG(MAP-VALUE)                                 00102700
102800               END-EXEC.                                          00102800
102900     SERVICE  RELOAD   SCHEMAPI.                                  00102900
103000*                                                                 00103000
103100     EXEC CICS GETMAIN                                            00103100
103200               SET(PCBSMAP-PTR)                                   00103200
103300               LENGTH(PCBSMAP-MWA)                                00103300
103400               INITIMG(MAP-VALUE)                                 00103400
103500               END-EXEC.                                          00103500
103600     SERVICE  RELOAD   PCBSMAPI.                                  00103600
103700*                                                                 00103700
103800     EXEC CICS GETMAIN                                            00103800
103900               SET(PARMMAP-PTR)                                   00103900
104000               LENGTH(PARMMAP-MWA)                                00104000
104100               INITIMG(MAP-VALUE)                                 00104100
104200               END-EXEC.                                          00104200
104300     SERVICE  RELOAD   PARMMAPI.                                  00104300
104400*                                                                 00104400
104500     EXEC CICS GETMAIN                                            00104500
104600               SET(DSPLMAP-PTR)                                   00104600
104700               LENGTH(DSPLMAP-MWA)                                00104700
104800               INITIMG(MAP-VALUE)                                 00104800
104900               END-EXEC.                                          00104900
105000     SERVICE  RELOAD   DSPLMAPI.                                  00105000
105100*                                                                 00105100
105200     GO TO B00-SCHE-REQUEST.                                      00105200
105300******************************************************************00105300
105400*    SEND ERRORS ON "ERROR" CONDITION                            *00105400
105500******************************************************************00105500
105600 A10-SEND-ERRORS.                                                 00105600
105700     SERVICE  RELOAD   DFHBLLDS.                                  00105700
105800*                                                                 00105800
105900     MOVE    ZEROES    TO SUB.                                    00105900
106000     MOVE    EIBFN     TO DECODE-TO-HEX.                          00106000
106100*                                                                 00106100
106200 A11-LOOP.                                                        00106200
106300     ADD       1       TO SUB.                                    00106300
106400     MOVE CH-BYT (SUB) TO CHAR-VALUE.                             00106400
106500     ADD  1 HEX-VALUE  GIVING SUBH.                               00106500
106600     MOVE HEX-ENTRY (SUBH) TO HX-BYT (SUB).                       00106600
106700     IF SUB IS LESS THAN 2                                        00106700
106800         GO TO A11-LOOP.                                          00106800
106900     MOVE HEX-HOLD-AREA TO FN-VALUE.                              00106900
107000*                                                                 00107000
107100     MOVE    ZEROES    TO SUB.                                    00107100
107200     MOVE   EIBRCODE   TO DECODE-TO-HEX.                          00107200
107300*                                                                 00107300
107400 A12-LOOP.                                                        00107400
107500     ADD       1       TO SUB.                                    00107500
107600     MOVE CH-BYT (SUB) TO CHAR-VALUE.                             00107600
107700     ADD  1 HEX-VALUE  GIVING SUBH.                               00107700
107800     MOVE HEX-ENTRY (SUBH) TO HX-BYT (SUB).                       00107800
107900     IF SUB IS LESS THAN 6                                        00107900
108000         GO TO A12-LOOP.                                          00108000
108100     MOVE HEX-HOLD-AREA TO RC-VALUE.                              00108100
108200*                                                                 00108200
108300     MOVE   EIBTRNID   TO ERROR-TRNID.                            00108300
108400     EXEC CICS SEND                                               00108400
108500               FROM(ERROR-MESSAGE)                                00108500
108600               LENGTH(ERR-MSG-LEN)                                00108600
108700               CTLCHAR(WRTFKFSA)                                  00108700
108800               ERASE                                              00108800
108900               END-EXEC.                                          00108900
109000*                                                                 00109000
109100     IF EIBTRNID = 'DLIP' OR 'DLUP'                               00109100
109200         EXEC CICS DELETEQ TS                                     00109200
109300                   QUEUE(TSDLIQUE)                                00109300
109400                   NOHANDLE                                       00109400
109500                   END-EXEC.                                      00109500
109600*                                                                 00109600
109700     EXEC CICS HANDLE ABEND                                       00109700
109800               CANCEL                                             00109800
109900               END-EXEC.                                          00109900
110000*                                                                 00110000
110100     EXEC CICS RETURN END-EXEC.                                   00110100
110200******************************************************************00110200
110300*    HANDLE CERTAIN ABENDS... ALL OTHERS, CONTINUE THE ABEND     *00110300
110400******************************************************************00110400
110500 A20-ABEND-ROUTINE.                                               00110500
110600     SERVICE  RELOAD   DFHBLLDS.                                  00110600
110700     EXEC CICS ASSIGN                                             00110700
110800               ABCODE(ABEND-CODE)                                 00110800
110900               END-EXEC.                                          00110900
111000*                                                                 00111000
111100     IF ABEND-CODE IS NOT EQUAL TO 'AKCT' AND 'ABM0'              00111100
111200         EXEC CICS DELETEQ TS                                     00111200
111300                   QUEUE(TSDLIQUE)                                00111300
111400                   NOHANDLE                                       00111400
111500                   END-EXEC                                       00111500
111600         EXEC CICS ABEND                                          00111600
111700                   ABCODE(ABEND-CODE)                             00111700
111800                   CANCEL                                         00111800
111900                   END-EXEC.                                      00111900
112000*                                                                 00112000
112100     IF ABEND-CODE IS EQUAL TO 'ABM0'                             00112100
112200         EXEC CICS HANDLE ABEND                                   00112200
112300                   RESET                                          00112300
112400                   END-EXEC                                       00112400
112500         SERVICE RELOAD SCHEMAPI                                  00112500
112600         SERVICE RELOAD PARMMAPI                                  00112600
112700         SERVICE RELOAD DSPLMAPI                                  00112700
112800         SERVICE RELOAD DLIUIB                                    00112800
112900         SERVICE RELOAD PCB-PTRS                                  00112900
113000         SERVICE RELOAD PCB-MASK                                  00113000
113100         SERVICE RELOAD SEGM-IOA                                  00113100
113200         MOVE RET-CODE TO SAVE-CODE                               00113200
113300         MOVE  SPACES  TO RET-CODE                                00113300
113400         GO TO H405-DLI-ERROR.                                    00113400
113500*                                                                 00113500
113600     EXEC CICS HANDLE ABEND                                       00113600
113700               CANCEL                                             00113700
113800               END-EXEC.                                          00113800
113900*                                                                 00113900
114000     MOVE   EIBTRNID   TO TIMEOUT-TRNID.                          00114000
114100     EXEC CICS SEND                                               00114100
114200               FROM(TIMEOUT-MESSAGE)                              00114200
114300               LENGTH(TMOUT-MSG-LEN)                              00114300
114400               CTLCHAR(WRTFKFSA)                                  00114400
114500               ERASE                                              00114500
114600               END-EXEC.                                          00114600
114700*                                                                 00114700
114800     IF EIBTRNID = 'DLIP' OR 'DLUP'                               00114800
114900         EXEC CICS DELETEQ TS                                     00114900
115000                   QUEUE(TSDLIQUE)                                00115000
115100                   NOHANDLE                                       00115100
115200                   END-EXEC.                                      00115200
115300*                                                                 00115300
115400     EXEC CICS RETURN                                             00115400
115500               END-EXEC.                                          00115500
115600/*****************************************************************00115600
115700*                                                                *00115700
115800*    PSB NAME REQUEST SECTION                                    *00115800
115900*                                                                *00115900
116000******************************************************************00116000
116100 B00-SCHE-REQUEST.                                                00116100
116200     EXEC CICS HANDLE AID                                         00116200
116300               PF1(B25-NEXT-SENTENCE)                             00116300
116400               PF3(B90-EXIT-APPLICATION)                          00116400
116500               PF7                                                00116500
116600               PF8                                                00116600
116700               PF13(B25-NEXT-SENTENCE)                            00116700
116800               PF15(B90-EXIT-APPLICATION)                         00116800
116900               PF19                                               00116900
117000               PF20                                               00117000
117100               CLEAR(B70-SEND-MAPONLY)                            00117100
117200               ENTER(B25-NEXT-SENTENCE)                           00117200
117300               END-EXEC.                                          00117300
117400                                                                  00117400
117500     MOVE    SPACES    TO SAVE-CODE.                              00117500
117600                                                                  00117600
117700     EXEC CICS ASSIGN                                             00117700
117800               STARTCODE(SAVE-CODE)                               00117800
117900               END-EXEC.                                          00117900
118000                                                                  00118000
118100     IF SAVE-CODE NOT = 'TD'                                      00118100
118200         MOVE  SPACES  TO SAVE-CODE                               00118200
118300         GO TO B70-SEND-MAPONLY                                   00118300
118400     ELSE                                                         00118400
118500     MOVE    SPACES    TO SAVE-CODE.                              00118500
118600                                                                  00118600
118700******************************************************************00118700
118800*    RECEIVE INITIAL REQUEST MAP                                 *00118800
118900******************************************************************00118900
119000 B20-RECEIVE.                                                     00119000
119100     EXEC CICS RECEIVE                                            00119100
119200               MAP(SCHEMAP)                                       00119200
119300               MAPSET(DLITMS0)                                    00119300
119400               INTO(SCHEMAPI)                                     00119400
119500               TERMINAL                                           00119500
119600               END-EXEC.                                          00119600
119700*                                                                 00119700
119800     GO TO B80-SEND-CURSOR.                                       00119800
119900*                                                                 00119900
120000 B25-NEXT-SENTENCE.                                               00120000
120100     EXEC CICS HANDLE CONDITION                                   00120100
120200               MAPFAIL                                            00120200
120300               END-EXEC.                                          00120300
120400*                                                                 00120400
120500     IF MAPCHCKI IS NOT EQUAL TO 'OK'                             00120500
120600         GO TO B70-SEND-MAPONLY.                                  00120600
120700*                                                                 00120700
120800     IF PSBNAMEI IS EQUAL TO LOW-VALUES                           00120800
120900         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00120900
121000             GO TO H100-PGRM-HELP                                 00121000
121100         ELSE                                                     00121100
121200             MOVE 'CICSPSB ' TO PSBNAMEO.                         00121200
121300******************************************************************00121300
121400*    SCHEDULE PSB NAME ENTERED                                   *00121400
121500******************************************************************00121500
121600 B40-SCHEDULE-PSB.                                                00121600
121700     CALL 'CBLTDLI' USING FUNC-PCB  PSBNAMEI  DLIUIB-PTR.         00121700
121800     SERVICE  RELOAD   DLIUIB.                                    00121800
121900     IF UIBFCTR IS NOT EQUAL TO LOW-VALUES                        00121900
122000         MOVE PSBNAMEI TO PSB-NAME                                00122000
122100         MOVE UIBFCTR  TO CHAR-VALUE                              00122100
122200         ADD 1 HEX-VALUE GIVING SUBH                              00122200
122300         MOVE HEX-ENTRY (SUBH) TO FC-VALUE                        00122300
122400         MOVE UIBDLTR  TO CHAR-VALUE                              00122400
122500         ADD 1 HEX-VALUE GIVING SUBH                              00122500
122600         MOVE HEX-ENTRY (SUBH) TO DL-VALUE                        00122600
122700         EXEC CICS SEND                                           00122700
122800                   FROM(SCHEDULE-ERROR)                           00122800
122900                   LENGTH(SCHE-ERR-LEN)                           00122900
123000                   CTLCHAR(WRTFKFSA)                              00123000
123100                   END-EXEC                                       00123100
123200         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00123200
123300             GO TO H00-SCHE-HELP                                  00123300
123400         ELSE                                                     00123400
123500             EXEC CICS HANDLE ABEND                               00123500
123600                       CANCEL                                     00123600
123700                       END-EXEC                                   00123700
123800             EXEC CICS RETURN                                     00123800
123900                       TRANSID(EIBTRNID)                          00123900
124000                       END-EXEC.                                  00124000
124100*                                                                 00124100
124200     IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                      00124200
124300         GO TO H100-PGRM-HELP.                                    00124300
124400*                                                                 00124400
124500     MOVE   UIBPCBAL   TO PCB-PTRS-PTR.                           00124500
124600     SERVICE  RELOAD   PCB-PTRS.                                  00124600
124700******************************************************************00124700
124800*    GET STORAGE FOR SEGMENT I/O AREA                            *00124800
124900******************************************************************00124900
125000 B50-GET-STORAGE.                                                 00125000
125100     EXEC CICS GETMAIN                                            00125100
125200               SET(SEGM-IOA-PTR)                                  00125200
125300               LENGTH(SEGM-IOL)                                   00125300
125400               INITIMG(MAP-VALUE)                                 00125400
125500               END-EXEC.                                          00125500
125600     SERVICE  RELOAD   SEGM-IOA.                                  00125600
125700*                                                                 00125700
125800     IF EIBTRNID = 'DLIP' OR 'DLUP'                               00125800
125900         EXEC CICS WRITEQ TS                                      00125900
126000                   QUEUE(TSDLIQUE)                                00126000
126100                   FROM(TSDLIQUE)                                 00126100
126200                   LENGTH(TSRECLEN)                               00126200
126300                   AUXILIARY                                      00126300
126400                   END-EXEC.                                      00126400
126500*                                                                 00126500
126600     GO TO C00-PCB-STATUS.                                        00126600
126700******************************************************************00126700
126800*    SEND OUTPUT MAP ON RETURN FROM PARAMETER REQUEST SCREEN     *00126800
126900******************************************************************00126900
127000 B60-SEND-OUTPUT.                                                 00127000
127100     EXEC CICS SEND                                               00127100
127200               MAP(SCHEMAP)                                       00127200
127300               MAPSET(DLITMS0)                                    00127300
127400               FROM(SCHEMAPO)                                     00127400
127500               TERMINAL                                           00127500
127600               ERASE                                              00127600
127700               END-EXEC.                                          00127700
127800*                                                                 00127800
127900     IF EIBTRNID = 'DLIP' OR 'DLUP'                               00127900
128000         EXEC CICS SEND                                           00128000
128100                   FROM(PRINT-IN-PROGRESS)                        00128100
128200                   LENGTH(PRT-IN-PROG-LEN)                        00128200
128300                   CTLCHAR(WRTFKFSA)                              00128300
128400                   END-EXEC                                       00128400
128500         MOVE  +0008   TO TSRECLEN                                00128500
128600         EXEC CICS START                                          00128600
128700                   TRANSID(PRINT-TRAN)                            00128700
128800                   TERMID(PRINT-TERM)                             00128800
128900                   FROM(TSDLIQUE)                                 00128900
129000                   LENGTH(TSRECLEN)                               00129000
129100                   END-EXEC.                                      00129100
129200*                                                                 00129200
129300     CALL 'CBLTDLI' USING FUNC-TERM.                              00129300
129400*                                                                 00129400
129500     EXEC CICS FREEMAIN                                           00129500
129600               DATA(SEGM-IOA)                                     00129600
129700               END-EXEC.                                          00129700
129800*                                                                 00129800
129900     GO TO B85-END-WITH-RETURN.                                   00129900
130000******************************************************************00130000
130100*    SEND MAPONLY MAP ON "MAPFAIL" CONDITION OR "CLEAR" AID      *00130100
130200******************************************************************00130200
130300 B70-SEND-MAPONLY.                                                00130300
130400     EXEC CICS SEND                                               00130400
130500               MAP(SCHEMAP)                                       00130500
130600               MAPSET(DLITMS0)                                    00130600
130700               MAPONLY                                            00130700
130800               TERMINAL                                           00130800
130900               ERASE                                              00130900
131000               END-EXEC.                                          00131000
131100*                                                                 00131100
131200     GO TO B85-END-WITH-RETURN.                                   00131200
131300******************************************************************00131300
131400*    SEND CURSOR ON UNUSED "PF" AND "PA" KEYS                    *00131400
131500******************************************************************00131500
131600 B80-SEND-CURSOR.                                                 00131600
131700     ADD  1  EIBCPOSN  GIVING CURSPOSN.                           00131700
131800     MOVE SCRRMBAD (CURSPOSN) TO CURSOR-ADR.                      00131800
131900*                                                                 00131900
132000     EXEC CICS SEND                                               00132000
132100               FROM(CURSOR-CONTROL)                               00132100
132200               LENGTH(CURS-CTL-LEN)                               00132200
132300               CTLCHAR(WRTFKFST)                                  00132300
132400               END-EXEC.                                          00132400
132500*                                                                 00132500
132600 B85-END-WITH-RETURN.                                             00132600
132700     EXEC CICS HANDLE ABEND                                       00132700
132800               CANCEL                                             00132800
132900               END-EXEC.                                          00132900
133000*                                                                 00133000
133100     EXEC CICS FREEMAIN                                           00133100
133200               DATA(DSPLMAPI)                                     00133200
133300               END-EXEC.                                          00133300
133400*                                                                 00133400
133500     EXEC CICS FREEMAIN                                           00133500
133600               DATA(PARMMAPI)                                     00133600
133700               END-EXEC.                                          00133700
133800*                                                                 00133800
133900     EXEC CICS FREEMAIN                                           00133900
134000               DATA(PCBSMAPI)                                     00134000
134100               END-EXEC.                                          00134100
134200*                                                                 00134200
134300     EXEC CICS FREEMAIN                                           00134300
134400               DATA(SCHEMAPI)                                     00134400
134500               END-EXEC.                                          00134500
134600*                                                                 00134600
134700     EXEC CICS RETURN                                             00134700
134800               TRANSID(EIBTRNID)                                  00134800
134900               END-EXEC.                                          00134900
135000******************************************************************00135000
135100*    EXIT APPLICATION ON "PF" KEY 3                              *00135100
135200******************************************************************00135200
135300 B90-EXIT-APPLICATION.                                            00135300
135400     MOVE   EIBTRNID   TO EXIT-TRNID.                             00135400
135500*                                                                 00135500
135600     EXEC CICS SEND                                               00135600
135700               FROM(EXIT-MESSAGE)                                 00135700
135800               LENGTH(EX-MSG-LEN)                                 00135800
135900               CTLCHAR(WRTFKFST)                                  00135900
136000               ERASE                                              00136000
136100               END-EXEC.                                          00136100
136200*                                                                 00136200
136300 B95-END-WITHOUT-RETURN.                                          00136300
136400     EXEC CICS HANDLE ABEND                                       00136400
136500               CANCEL                                             00136500
136600               END-EXEC.                                          00136600
136700*                                                                 00136700
136800     EXEC CICS FREEMAIN                                           00136800
136900               DATA(DSPLMAPI)                                     00136900
137000               END-EXEC.                                          00137000
137100*                                                                 00137100
137200     EXEC CICS FREEMAIN                                           00137200
137300               DATA(PARMMAPI)                                     00137300
137400               END-EXEC.                                          00137400
137500*                                                                 00137500
137600     EXEC CICS FREEMAIN                                           00137600
137700               DATA(PCBSMAPI)                                     00137700
137800               END-EXEC.                                          00137800
137900*                                                                 00137900
138000     EXEC CICS FREEMAIN                                           00138000
138100               DATA(SCHEMAPI)                                     00138100
138200               END-EXEC.                                          00138200
138300*                                                                 00138300
138400     EXEC CICS RETURN                                             00138400
138500               END-EXEC.                                          00138500
138600/*****************************************************************00138600
138700*                                                                *00138700
138800*    PCB STATUS DISPLAY SECTION                                  *00138800
138900*                                                                *00138900
139000******************************************************************00139000
139100 C00-PCB-STATUS.                                                  00139100
139200     EXEC CICS HANDLE AID                                         00139200
139300               PF1(C45-NEXT-SENTENCE)                             00139300
139400               PF3(B60-SEND-OUTPUT)                               00139400
139500               PF7                                                00139500
139600               PF8                                                00139600
139700               PF13(C45-NEXT-SENTENCE)                            00139700
139800               PF15(B60-SEND-OUTPUT)                              00139800
139900               PF19                                               00139900
140000               PF20                                               00140000
140100               CLEAR(B60-SEND-OUTPUT)                             00140100
140200               ENTER(C45-NEXT-SENTENCE)                           00140200
140300               END-EXEC.                                          00140300
140400******************************************************************00140400
140500*    FORMAT SCREEN IN PREPARATION                                *00140500
140600******************************************************************00140600
140700 C10-FORMAT-SCREEN.                                               00140700
140800     IF EIBTRNID IS EQUAL TO 'DLIS' OR 'DLUS'                     00140800
140900         EXEC CICS SEND                                           00140900
141000                   MAP(PCBSMAP)                                   00141000
141100                   MAPSET(DLITMS0)                                00141100
141200                   MAPONLY                                        00141200
141300                   TERMINAL                                       00141300
141400                   ERASE                                          00141400
141500                   ALARM                                          00141500
141600                   CURSOR(0481)                                   00141600
141700                   END-EXEC.                                      00141700
141800******************************************************************00141800
141900*    DISPLAY INFO & STATUS OF EACH PCB IN PCB LIST               *00141900
142000******************************************************************00142000
142100     MOVE    ZEROES    TO SUB.                                    00142100
142200 C20-COUNT-PCBS.                                                  00142200
142300     ADD       1       TO SUB.                                    00142300
142400     MOVE PCB-PTR (SUB) TO PCB-MASK-PTR.                          00142400
142500     SERVICE  RELOAD   PCB-MASK.                                  00142500
142600*                                                                 00142600
142700     IF EIBTRNID IS EQUAL TO 'DLIT' OR 'DLIS' OR 'DLIP'           00142700
142800         IF (PROC-OPT1 = 'A' OR 'I' OR 'R' OR 'D')                00142800
142900         OR (PROC-OPT2 = 'A' OR 'I' OR 'R' OR 'D')                00142900
143000         OR (PROC-OPT3 = 'A' OR 'I' OR 'R' OR 'D')                00143000
143100         OR (PROC-OPT4 = 'A' OR 'I' OR 'R' OR 'D')                00143100
143200             MOVE EIBTRNID TO UPDATE-TRNID                        00143200
143300             EXEC CICS SEND                                       00143300
143400                       FROM(UPDATE-INTENT)                        00143400
143500                       LENGTH(UPD-INT-LEN)                        00143500
143600                       CTLCHAR(WRTFKFST)                          00143600
143700                       ERASE                                      00143700
143800                       END-EXEC                                   00143800
143900             EXEC CICS DELETEQ TS                                 00143900
144000                       QUEUE(TSDLIQUE)                            00144000
144100                       NOHANDLE                                   00144100
144200                       END-EXEC                                   00144200
144300             GO TO B95-END-WITHOUT-RETURN.                        00144300
144400*                                                                 00144400
144500     IF EIBTRNID IS NOT EQUAL TO 'DLIS' AND 'DLUS'                00144500
144600         GO TO C30-CONTINUE.                                      00144600
144700*                                                                 00144700
144800     MOVE STAT-POSN (SUB) TO STATUS-ADR.                          00144800
144900     MOVE     SUB      TO STATUS-NUM.                             00144900
145000     MOVE   DBD-NAME   TO STATUS-DBD.                             00145000
145100     MOVE   PROC-OPT   TO STATUS-OPT.                             00145100
145200     CALL 'CBLTDLI' USING FUNC-GU PCB-MASK SEGM-IOA.              00145200
145300     IF RET-CODE IS EQUAL TO SPACES                               00145300
145400         MOVE   '0'    TO STATUS-AT1                              00145400
145500         MOVE   'Ok'   TO STATUS-RET                              00145500
145600     ELSE                                                         00145600
145700         MOVE   '8'    TO STATUS-AT1                              00145700
145800         MOVE RET-CODE TO STATUS-RET.                             00145800
145900     MOVE   UIBFCTR    TO CHAR-VALUE.                             00145900
146000     ADD  1 HEX-VALUE  GIVING SUBH.                               00146000
146100     MOVE HEX-ENTRY (SUBH) TO STATUS-FCV.                         00146100
146200     MOVE   UIBDLTR    TO CHAR-VALUE.                             00146200
146300     ADD  1 HEX-VALUE  GIVING SUBH.                               00146300
146400     MOVE HEX-ENTRY (SUBH) TO STATUS-DLV.                         00146400
146500     IF '00' IS EQUAL TO STATUS-FCV AND STATUS-DLV                00146500
146600         MOVE   '0'    TO STATUS-AT2                              00146600
146700     ELSE                                                         00146700
146800         MOVE   '8'    TO STATUS-AT2.                             00146800
146900*                                                                 00146900
147000     EXEC CICS SEND                                               00147000
147100               FROM(STATUS-LINE)                                  00147100
147200               LENGTH(ST-LN-LEN)                                  00147200
147300               CTLCHAR(WRTLKFRS)                                  00147300
147400               END-EXEC.                                          00147400
147500 C30-CONTINUE.                                                    00147500
147600*                                                                 00147600
147700* THE NUMBER OF PCBS IN THE SCHEDULED PSB IS DETERMINED BY LOOPING00147700
147800* THROUGH THE PCB POINTER LIST WHILE CHECKING FOR A X'80' VALUE IN00147800
147900* THE LEFT-MOST BYTE OF THE ADDRESS CONSTANT.  DL/I SETS THAT     00147900
148000* VALUE IN THE UNUSED BYTE OF THE 4-BYTE PARAMETER WHICH POINTS TO00148000
148100* THE LAST PCB IN THE SCHEDULED PSB.  I HAVE ALLOWED FOR UP TO 32.00148100
148200*                                                                 00148200
148300****** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'80' *******00148300
148400     IF PCB-PTR-BYTE1 (SUB) IS NOT EQUAL TO 'Ø'                   00148400
148500         IF SUB IS LESS THAN 32                                   00148500
148600             GO TO C20-COUNT-PCBS.                                00148600
148700*                                                                 00148700
148800     MOVE     SUB      TO PCB-CNT.                                00148800
148900*                                                                 00148900
149000     IF EIBTRNID IS NOT EQUAL TO 'DLIS' AND 'DLUS'                00149000
149100         GO TO D00-PARM-REQUEST.                                  00149100
149200*                                                                 00149200
149300     EXEC CICS SEND                                               00149300
149400               FROM(STATUS-COMPLETE)                              00149400
149500               LENGTH(STAT-COMP-LEN)                              00149500
149600               CTLCHAR(WRTFKFST)                                  00149600
149700               END-EXEC.                                          00149700
149800*                                                                 00149800
149900     EXEC CICS RECEIVE                                            00149900
150000               INTO(PCBSMAPI)                                     00150000
150100               LENGTH(PCBSMAP-MWA)                                00150100
150200               BUFFER                                             00150200
150300               ASIS                                               00150300
150400               END-EXEC.                                          00150400
150500     SERVICE  RELOAD   PCBSMAPI.                                  00150500
150600******************************************************************00150600
150700*    WAIT UNTIL THE USER IS READY TO COMMENCE                    *00150700
150800******************************************************************00150800
150900 C40-RECEIVE.                                                     00150900
151000     EXEC CICS RECEIVE                                            00151000
151100               END-EXEC.                                          00151100
151200*                                                                 00151200
151300     GO TO C80-SEND-CURSOR.                                       00151300
151400*                                                                 00151400
151500 C45-NEXT-SENTENCE.                                               00151500
151600     IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                      00151600
151700         GO TO H200-PCBS-HELP.                                    00151700
151800*                                                                 00151800
151900     GO TO D00-PARM-REQUEST.                                      00151900
152000******************************************************************00152000
152100*    REDISPLAY STATUS ON RETURN FROM PARMS REQUEST OR HELP       *00152100
152200******************************************************************00152200
152300 C70-REDISPLAY.                                                   00152300
152400     EXEC CICS HANDLE AID                                         00152400
152500               PF1(C45-NEXT-SENTENCE)                             00152500
152600               PF3(B60-SEND-OUTPUT)                               00152600
152700               PF7                                                00152700
152800               PF8                                                00152800
152900               PF13(C45-NEXT-SENTENCE)                            00152900
153000               PF15(B60-SEND-OUTPUT)                              00153000
153100               PF19                                               00153100
153200               PF20                                               00153200
153300               CLEAR(B60-SEND-OUTPUT)                             00153300
153400               ENTER(C45-NEXT-SENTENCE)                           00153400
153500               END-EXEC.                                          00153500
153600*                                                                 00153600
153700     EXEC CICS SEND                                               00153700
153800               FROM(PCBSMAPO)                                     00153800
153900               LENGTH(PCBSMAP-MWA)                                00153900
154000               CTLCHAR(WRTFKFRS)                                  00154000
154100               ERASE                                              00154100
154200               END-EXEC.                                          00154200
154300*                                                                 00154300
154400     GO TO C40-RECEIVE.                                           00154400
154500******************************************************************00154500
154600*    SEND CURSOR ON UNUSED "PF" AND "PA" KEYS                    *00154600
154700******************************************************************00154700
154800 C80-SEND-CURSOR.                                                 00154800
154900     ADD  1  EIBCPOSN  GIVING CURSPOSN.                           00154900
155000     MOVE SCRRMBAD (CURSPOSN) TO CURSOR-ADR.                      00155000
155100*                                                                 00155100
155200     EXEC CICS SEND                                               00155200
155300               FROM(CURSOR-CONTROL)                               00155300
155400               LENGTH(CURS-CTL-LEN)                               00155400
155500               CTLCHAR(WRTFKFST)                                  00155500
155600               END-EXEC.                                          00155600
155700*                                                                 00155700
155800     GO TO C40-RECEIVE.                                           00155800
155900/*****************************************************************00155900
156000*                                                                *00156000
156100*    CALL PARAMETERS REQUEST SECTION                             *00156100
156200*                                                                *00156200
156300******************************************************************00156300
156400 D00-PARM-REQUEST.                                                00156400
156500     EXEC CICS HANDLE AID                                         00156500
156600               PF1(D30-PROCESS-INPUT)                             00156600
156700               PF3(D90-PARM-RETURN)                               00156700
156800               PF7                                                00156800
156900               PF8                                                00156900
157000               PF13(D30-PROCESS-INPUT)                            00157000
157100               PF15(D90-PARM-RETURN)                              00157100
157200               PF19                                               00157200
157300               PF20                                               00157300
157400               CLEAR(D10-SEND-OUTPUT)                             00157400
157500               ENTER(D30-PROCESS-INPUT)                           00157500
157600               END-EXEC.                                          00157600
157700******************************************************************00157700
157800*    SEND OUTPUT MAP FOR INITIALIZATION OR ON "CLEAR" AID        *00157800
157900******************************************************************00157900
158000 D10-SEND-OUTPUT.                                                 00158000
158100     MOVE  LOW-VALUES  TO PARMMAPO.                               00158100
158200     MOVE   PSBNAMEI   TO PSBHOLDO.                               00158200
158300     MOVE   PCB-CNT    TO PCBHOLDO.                               00158300
158400*                                                                 00158400
158500     EXEC CICS SEND                                               00158500
158600               MAP(PARMMAP)                                       00158600
158700               MAPSET(DLITMS0)                                    00158700
158800               FROM(PARMMAPO)                                     00158800
158900               TERMINAL                                           00158900
159000               ERASE                                              00159000
159100               END-EXEC.                                          00159100
159200******************************************************************00159200
159300*    RECEIVE INPUT MAP                                           *00159300
159400******************************************************************00159400
159500 D20-RECEIVE-MAP.                                                 00159500
159600     EXEC CICS RECEIVE                                            00159600
159700               MAP(PARMMAP)                                       00159700
159800               MAPSET(DLITMS0)                                    00159800
159900               INTO(PARMMAPI)                                     00159900
160000               TERMINAL                                           00160000
160100               END-EXEC.                                          00160100
160200*                                                                 00160200
160300     GO TO D80-SEND-CURSOR.                                       00160300
160400******************************************************************00160400
160500*    PROCESS INPUT PARAMETERS                                    *00160500
160600******************************************************************00160600
160700 D30-PROCESS-INPUT.                                               00160700
160800     MOVE    ZEROES    TO PARM-CNT.                               00160800
160900************ INITIALIZE THE FUNCTION CODE IF OMITTED *************00160900
161000     IF FUNCCDEI IS EQUAL TO LOW-VALUES                           00161000
161100         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00161100
161200             GO TO H300-PARM-HELP                                 00161200
161300         ELSE                                                     00161300
161400             MOVE SPACES TO FUNCCDEO.                             00161400
161500     ADD       1       TO PARM-CNT.                               00161500
161600********** PARM COUNT MUST BE A NUMERIC VALUE (IF ANY) ***********00161600
161700     IF PARMCNTI IS NOT EQUAL TO LOW-VALUES                       00161700
161800         IF PARMCNTI IS NUMERIC                                   00161800
161900             IF PARMCNTO IS NOT LESS THAN 3                       00161900
162000                 IF PARMCNTO IS NOT GREATER THAN 8                00162000
162100                     MOVE PARMCNTO TO SAVE-CNT                    00162100
162200                 ELSE                                             00162200
162300                     MOVE    -1    TO PARMCNTL                    00162300
162400                     MOVE SCRBUFAD (12 3) TO ARROW2-ADR           00162400
162500             ELSE                                                 00162500
162600                 MOVE    -1    TO PARMCNTL                        00162600
162700                 MOVE SCRBUFAD (10 3) TO ARROW2-ADR               00162700
162800         ELSE                                                     00162800
162900             MOVE    -1    TO PARMCNTL                            00162900
163000             MOVE SCRBUFAD (8 3) TO ARROW2-ADR                    00163000
163100     ELSE                                                         00163100
163200         MOVE  ZEROES  TO SAVE-CNT.                               00163200
163300     IF PARMCNTL IS EQUAL TO -1                                   00163300
163400         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00163400
163500             GO TO H303-COUNT-ERROR                               00163500
163600         ELSE                                                     00163600
163700             EXEC CICS SEND                                       00163700
163800                       MAP(PARMMAP)                               00163800
163900                       MAPSET(DLITMS0)                            00163900
164000                       FROM(PARMMAPO)                             00164000
164100                       TERMINAL                                   00164100
164200                       FREEKB                                     00164200
164300                       ALARM                                      00164300
164400                       CURSOR                                     00164400
164500                       END-EXEC                                   00164500
164600             GO TO D20-RECEIVE-MAP.                               00164600
164700********************* SELECT THE PCB DESIRED *********************00164700
164800     IF PCBNUMBI IS NUMERIC                                       00164800
164900         IF PCBNUMBO IS NOT GREATER THAN PCB-CNT                  00164900
165000             IF PCBNUMBO IS EQUAL TO ZERO                         00165000
165100                 IF DBDINPTI IS EQUAL TO REQUEST-DBD-NAME         00165100
165200                     MOVE -1 TO DBDINPTL                          00165200
165300                     MOVE FLDUNBRF TO DBDINPTA                    00165300
165400                     MOVE SCRBUFAD (12 3) TO ARROW3-ADR           00165400
165500                 ELSE                                             00165500
165600                     IF DBDINPTI IS EQUAL TO LOW-VALUES OR SPACES 00165600
165700                         MOVE -1 TO DBDINPTL                      00165700
165800                         MOVE FLDUNBRF TO DBDINPTA                00165800
165900                         MOVE REQUEST-DBD-NAME TO DBDINPTA        00165900
166000                         MOVE SCRBUFAD (12 3) TO ARROW3-ADR       00166000
166100                     ELSE                                         00166100
166200                         PERFORM D31-SELECT-PCB                   00166200
166300                             VARYING SUB FROM 1 BY 1              00166300
166400                               UNTIL SUB IS GREATER THAN PCB-CNT  00166400
166500                                 OR  DBDINPTI IS EQUAL TO DBD-NAME00166500
166600                         IF SUB IS GREATER THAN PCB-CNT           00166600
166700                             MOVE -1 TO DBDINPTL                  00166700
166800                             MOVE FLDUNBRF TO DBDINPTA            00166800
166900                             MOVE SCRBUFAD (16 3) TO ARROW3-ADR   00166900
167000                         ELSE                                     00167000
167100                             SUBTRACT 1 FROM SUB                  00167100
167200                             MOVE SUB TO PCBNUMBO                 00167200
167300                             MOVE REQUEST-DBD-NAME TO DBDINPTO    00167300
167400                             MOVE SCRBUFAD (14 3) TO ARROW3-ADR   00167400
167500                             GO TO D32-VALIDATE-DBD               00167500
167600             ELSE                                                 00167600
167700                 MOVE PCBNUMBO TO SUB                             00167700
167800         ELSE                                                     00167800
167900             MOVE  -1  TO PCBNUMBL                                00167900
168000             MOVE SCRBUFAD (18 3) TO ARROW3-ADR                   00168000
168100     ELSE                                                         00168100
168200         MOVE    -1    TO PCBNUMBL                                00168200
168300         MOVE SCRBUFAD (8 3) TO ARROW3-ADR.                       00168300
168400     IF -1 IS EQUAL TO PCBNUMBL OR DBDINPTL                       00168400
168500         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00168500
168600             GO TO H304-PCB-ERROR                                 00168600
168700         ELSE                                                     00168700
168800             EXEC CICS SEND                                       00168800
168900                       MAP(PARMMAP)                               00168900
169000                       MAPSET(DLITMS0)                            00169000
169100                       FROM(PARMMAPO)                             00169100
169200                       TERMINAL                                   00169200
169300                       FREEKB                                     00169300
169400                       ALARM                                      00169400
169500                       CURSOR                                     00169500
169600                       END-EXEC                                   00169600
169700             GO TO D20-RECEIVE-MAP.                               00169700
169800***************** ADJUST POINTER TO SELECTED PCB *****************00169800
169900 D31-SELECT-PCB.                                                  00169900
170000     MOVE PCB-PTR (SUB) TO PCB-MASK-PTR.                          00170000
170100     SERVICE  RELOAD   PCB-MASK.                                  00170100
170200     MOVE SCRBUFAD (10 3) TO ARROW3-ADR.                          00170200
170300***************** VALIDATE AUTHORIZED DATABASES ******************00170300
170400 D32-VALIDATE-DBD.                                                00170400
170500*    IF DBD-NAME IS NOT EQUAL TO '        '                       00170500
170600*                            AND '        '                       00170600
170700*                            AND '        '                       00170700
170800*        MOVE    -1    TO PCBNUMBL.                               00170800
170900*    IF PCBNUMBL IS EQUAL TO -1                                   00170900
171000*        IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00171000
171100*            GO TO H304-PCB-ERROR                                 00171100
171200*        ELSE                                                     00171200
171300*            EXEC CICS SEND                                       00171300
171400*                      MAP(PARMMAP)                               00171400
171500*                      MAPSET(DLITMS0)                            00171500
171600*                      FROM(PARMMAPO)                             00171600
171700*                      TERMINAL                                   00171700
171800*                      FREEKB                                     00171800
171900*                      ALARM                                      00171900
172000*                      CURSOR                                     00172000
172100*                      END-EXEC                                   00172100
172200*            GO TO D20-RECEIVE-MAP.                               00172200
172300     ADD       1       TO PARM-CNT.                               00172300
172400******************* COUNT THE SEGMENT I/O AREA *******************00172400
172500     ADD       1       TO PARM-CNT.                               00172500
172600**************** FORMAT SEGMENT SEARCH ARGUMENT 1  ***************00172600
172700 D41-FORMAT-SSA1.                                                 00172700
172800     IF LOW-VALUES IS EQUAL TO SEGNAM1I AND KEYNAM1I              00172800
172900                           AND RELOPR1I AND KEYVAL1I              00172900
173000         GO TO D49-SSAS-COMPLETE.                                 00173000
173100     IF SEGNAM1I IS EQUAL TO LOW-VALUES                           00173100
173200         MOVE  SPACES  TO SEGNAM1O.                               00173200
173300     IF KEYNAM1I IS EQUAL TO LOW-VALUES                           00173300
173400         MOVE  SPACES  TO KEYNAM1O.                               00173400
173500     IF RELOPR1I IS EQUAL TO LOW-VALUES                           00173500
173600         MOVE  SPACES  TO RELOPR1O.                               00173600
173700     MOVE   KEYVAL1L   TO VAR-LENGTH.                             00173700
173800     MOVE   KEYVAL1I   TO VAR-VALUE, VAR-HEXVAL.                  00173800
173900     TRANSFORM VAR-VALUE FROM FIELD-MARK TO LOW-VALUE.            00173900
174000     IF VAR-TEST = HEX-QUOTED                                     00174000
174100         MOVE    1     TO SUB-LINE                                00174100
174200         PERFORM D46-EDIT-HEX-KEY THRU D46-EXIT-EDIT.             00174200
174300     MOVE    SPACES    TO SSA1-IOA.                               00174300
174400     IF KEYVAL1L IS EQUAL TO ZERO                                 00174400
174500         STRING SEGNAM1I ' ' DELIMITED BY SIZE INTO SSA1-IOA      00174500
174600         MOVE LOW-VALUES TO KEYNAM1O RELOPR1O KEYVAL1O            00174600
174700     ELSE                                                         00174700
174800         STRING SEGNAM1I '(' KEYNAM1I RELOPR1I VAR-VALUE ')'      00174800
174900             DELIMITED BY SIZE INTO SSA1-IOA                      00174900
175000         MOVE KEYVAL1L TO VAR-LENGTH                              00175000
175100         MOVE KEYVAL1I TO VAR-VALUE                               00175100
175200         MOVE LOW-VALUES TO KEYVAL1O                              00175200
175300         STRING VAR-VALUE DELIMITED BY SIZE INTO KEYVAL1O.        00175300
175400     ADD       1       TO PARM-CNT.                               00175400
175500**************** FORMAT SEGMENT SEARCH ARGUMENT 2  ***************00175500
175600 D42-FORMAT-SSA2.                                                 00175600
175700     IF LOW-VALUES IS EQUAL TO SEGNAM2I AND KEYNAM2I              00175700
175800                           AND RELOPR2I AND KEYVAL2I              00175800
175900         GO TO D49-SSAS-COMPLETE.                                 00175900
176000     IF SEGNAM2I IS EQUAL TO LOW-VALUES                           00176000
176100         MOVE  SPACES  TO SEGNAM2O.                               00176100
176200     IF KEYNAM2I IS EQUAL TO LOW-VALUES                           00176200
176300         MOVE  SPACES  TO KEYNAM2O.                               00176300
176400     IF RELOPR2I IS EQUAL TO LOW-VALUES                           00176400
176500         MOVE  SPACES  TO RELOPR2O.                               00176500
176600     MOVE   KEYVAL2L   TO VAR-LENGTH.                             00176600
176700     MOVE   KEYVAL2I   TO VAR-VALUE, VAR-HEXVAL.                  00176700
176800     TRANSFORM VAR-VALUE FROM FIELD-MARK TO LOW-VALUE.            00176800
176900     IF VAR-TEST = HEX-QUOTED                                     00176900
177000         MOVE    2     TO SUB-LINE                                00177000
177100         PERFORM D46-EDIT-HEX-KEY THRU D46-EXIT-EDIT.             00177100
177200     MOVE    SPACES    TO SSA2-IOA.                               00177200
177300     IF KEYVAL2L IS EQUAL TO ZERO                                 00177300
177400         STRING SEGNAM2I ' ' DELIMITED BY SIZE INTO SSA2-IOA      00177400
177500         MOVE LOW-VALUES TO KEYNAM2O RELOPR2O KEYVAL2O            00177500
177600     ELSE                                                         00177600
177700         STRING SEGNAM2I '(' KEYNAM2I RELOPR2I VAR-VALUE ')'      00177700
177800             DELIMITED BY SIZE INTO SSA2-IOA                      00177800
177900         MOVE KEYVAL2L TO VAR-LENGTH                              00177900
178000         MOVE KEYVAL2I TO VAR-VALUE                               00178000
178100         MOVE LOW-VALUES TO KEYVAL2O                              00178100
178200         STRING VAR-VALUE DELIMITED BY SIZE INTO KEYVAL2O.        00178200
178300     ADD       1       TO PARM-CNT.                               00178300
178400**************** FORMAT SEGMENT SEARCH ARGUMENT 3  ***************00178400
178500 D43-FORMAT-SSA3.                                                 00178500
178600     IF LOW-VALUES IS EQUAL TO SEGNAM3I AND KEYNAM3I              00178600
178700                           AND RELOPR3I AND KEYVAL3I              00178700
178800         GO TO D49-SSAS-COMPLETE.                                 00178800
178900     IF SEGNAM3I IS EQUAL TO LOW-VALUES                           00178900
179000         MOVE  SPACES  TO SEGNAM3O.                               00179000
179100     IF KEYNAM3I IS EQUAL TO LOW-VALUES                           00179100
179200         MOVE  SPACES  TO KEYNAM3O.                               00179200
179300     IF RELOPR3I IS EQUAL TO LOW-VALUES                           00179300
179400         MOVE  SPACES  TO RELOPR3O.                               00179400
179500     MOVE   KEYVAL3L   TO VAR-LENGTH.                             00179500
179600     MOVE   KEYVAL3I   TO VAR-VALUE, VAR-HEXVAL.                  00179600
179700     TRANSFORM VAR-VALUE FROM FIELD-MARK TO LOW-VALUE.            00179700
179800     IF VAR-TEST = HEX-QUOTED                                     00179800
179900         MOVE    3     TO SUB-LINE                                00179900
180000         PERFORM D46-EDIT-HEX-KEY THRU D46-EXIT-EDIT.             00180000
180100     MOVE    SPACES    TO SSA3-IOA.                               00180100
180200     IF KEYVAL3L IS EQUAL TO ZERO                                 00180200
180300         STRING SEGNAM3I ' ' DELIMITED BY SIZE INTO SSA3-IOA      00180300
180400         MOVE LOW-VALUES TO KEYNAM3O RELOPR3O KEYVAL3O            00180400
180500     ELSE                                                         00180500
180600         STRING SEGNAM3I '(' KEYNAM3I RELOPR3I VAR-VALUE ')'      00180600
180700             DELIMITED BY SIZE INTO SSA3-IOA                      00180700
180800         MOVE KEYVAL3L TO VAR-LENGTH                              00180800
180900         MOVE KEYVAL3I TO VAR-VALUE                               00180900
181000         MOVE LOW-VALUES TO KEYVAL3O                              00181000
181100         STRING VAR-VALUE DELIMITED BY SIZE INTO KEYVAL3O.        00181100
181200     ADD       1       TO PARM-CNT.                               00181200
181300**************** FORMAT SEGMENT SEARCH ARGUMENT 4  ***************00181300
181400 D44-FORMAT-SSA4.                                                 00181400
181500     IF LOW-VALUES IS EQUAL TO SEGNAM4I AND KEYNAM4I              00181500
181600                           AND RELOPR4I AND KEYVAL4I              00181600
181700         GO TO D49-SSAS-COMPLETE.                                 00181700
181800     IF SEGNAM4I IS EQUAL TO LOW-VALUES                           00181800
181900         MOVE  SPACES  TO SEGNAM4O.                               00181900
182000     IF KEYNAM4I IS EQUAL TO LOW-VALUES                           00182000
182100         MOVE  SPACES  TO KEYNAM4O.                               00182100
182200     IF RELOPR4I IS EQUAL TO LOW-VALUES                           00182200
182300         MOVE  SPACES  TO RELOPR4O.                               00182300
182400     MOVE   KEYVAL4L   TO VAR-LENGTH.                             00182400
182500     MOVE   KEYVAL4I   TO VAR-VALUE, VAR-HEXVAL.                  00182500
182600     TRANSFORM VAR-VALUE FROM FIELD-MARK TO LOW-VALUE.            00182600
182700     IF VAR-TEST = HEX-QUOTED                                     00182700
182800         MOVE    4     TO SUB-LINE                                00182800
182900         PERFORM D46-EDIT-HEX-KEY THRU D46-EXIT-EDIT.             00182900
183000     MOVE    SPACES    TO SSA4-IOA.                               00183000
183100     IF KEYVAL4L IS EQUAL TO ZERO                                 00183100
183200         STRING SEGNAM4I ' ' DELIMITED BY SIZE INTO SSA4-IOA      00183200
183300         MOVE LOW-VALUES TO KEYNAM4O RELOPR4O KEYVAL4O            00183300
183400     ELSE                                                         00183400
183500         STRING SEGNAM4I '(' KEYNAM4I RELOPR4I VAR-VALUE ')'      00183500
183600             DELIMITED BY SIZE INTO SSA4-IOA                      00183600
183700         MOVE KEYVAL4L TO VAR-LENGTH                              00183700
183800         MOVE KEYVAL4I TO VAR-VALUE                               00183800
183900         MOVE LOW-VALUES TO KEYVAL4O                              00183900
184000         STRING VAR-VALUE DELIMITED BY SIZE INTO KEYVAL4O.        00184000
184100     ADD       1       TO PARM-CNT.                               00184100
184200**************** FORMAT SEGMENT SEARCH ARGUMENT 5  ***************00184200
184300 D45-FORMAT-SSA5.                                                 00184300
184400     IF LOW-VALUES IS EQUAL TO SEGNAM5I AND KEYNAM5I              00184400
184500                           AND RELOPR5I AND KEYVAL5I              00184500
184600         GO TO D49-SSAS-COMPLETE.                                 00184600
184700     IF SEGNAM5I IS EQUAL TO LOW-VALUES                           00184700
184800         MOVE  SPACES  TO SEGNAM5O.                               00184800
184900     IF KEYNAM5I IS EQUAL TO LOW-VALUES                           00184900
185000         MOVE  SPACES  TO KEYNAM5O.                               00185000
185100     IF RELOPR5I IS EQUAL TO LOW-VALUES                           00185100
185200         MOVE  SPACES  TO RELOPR5O.                               00185200
185300     MOVE   KEYVAL5L   TO VAR-LENGTH.                             00185300
185400     MOVE   KEYVAL5I   TO VAR-VALUE, VAR-HEXVAL.                  00185400
185500     TRANSFORM VAR-VALUE FROM FIELD-MARK TO LOW-VALUE.            00185500
185600     IF VAR-TEST = HEX-QUOTED                                     00185600
185700         MOVE    5     TO SUB-LINE                                00185700
185800         PERFORM D46-EDIT-HEX-KEY THRU D46-EXIT-EDIT.             00185800
185900     MOVE    SPACES    TO SSA5-IOA.                               00185900
186000     IF KEYVAL5L IS EQUAL TO ZERO                                 00186000
186100         STRING SEGNAM5I ' ' DELIMITED BY SIZE INTO SSA5-IOA      00186100
186200         MOVE LOW-VALUES TO KEYNAM5O RELOPR5O KEYVAL5O            00186200
186300     ELSE                                                         00186300
186400         STRING SEGNAM5I '(' KEYNAM5I RELOPR5I VAR-VALUE ')'      00186400
186500             DELIMITED BY SIZE INTO SSA5-IOA                      00186500
186600         MOVE KEYVAL5L TO VAR-LENGTH                              00186600
186700         MOVE KEYVAL5I TO VAR-VALUE                               00186700
186800         MOVE LOW-VALUES TO KEYVAL5O                              00186800
186900         STRING VAR-VALUE DELIMITED BY SIZE INTO KEYVAL5O.        00186900
187000     ADD       1       TO PARM-CNT.                               00187000
187100*                                                                 00187100
187200     GO TO D49-SSAS-COMPLETE.                                     00187200
187300******************************************************************00187300
187400*    HANDLE HEXIDECIMAL KEY VALUE INPUTS                         *00187400
187500******************************************************************00187500
187600 D46-EDIT-HEX-KEY.                                                00187600
187700     COMPUTE VAR-HEXLEN = (VAR-LENGTH - 3) / 2.                   00187700
187800     MOVE  VAR-VALUE   TO VAR-HEXVAL.                             00187800
187900     MOVE  VAR-HEXLEN  TO VAR-LENGTH.                             00187900
188000     PERFORM D47-CONVERT-HEX-KEY THRU D48-EXIT-CONVERT            00188000
188100         VARYING SUB FROM 1 BY 1                                  00188100
188200           UNTIL SUB IS GREATER THAN VAR-HEXLEN.                  00188200
188300 D46-EXIT-EDIT.                                                   00188300
188400     EXIT.                                                        00188400
188500*                                                                 00188500
188600 D47-CONVERT-HEX-KEY.                                             00188600
188700     SET    HEX-SUB    TO +1.                                     00188700
188800     MOVE      1       TO SUBH.                                   00188800
188900     SEARCH HEX-ENTRY VARYING SUBH                                00188900
189000         WHEN HEX-ENTRY (SUBH) IS EQUAL TO VAR-HEX (SUB)          00189000
189100             SUBTRACT 1 FROM SUBH GIVING HEX-VALUE                00189100
189200             MOVE CHAR-VALUE TO VAR-BYTE (SUB)                    00189200
189300             GO TO D48-EXIT-CONVERT.                              00189300
189400     MOVE  LOW-VALUE   TO VAR-BYTE (SUB).                         00189400
189500     IF SUB-LINE IS EQUAL TO 1                                    00189500
189600         MOVE    -1    TO KEYVAL1L                                00189600
189700     ELSE                                                         00189700
189800     IF SUB-LINE IS EQUAL TO 2                                    00189800
189900         MOVE    -1    TO KEYVAL2L                                00189900
190000     ELSE                                                         00190000
190100     IF SUB-LINE IS EQUAL TO 3                                    00190100
190200         MOVE    -1    TO KEYVAL3L                                00190200
190300     ELSE                                                         00190300
190400     IF SUB-LINE IS EQUAL TO 4                                    00190400
190500         MOVE    -1    TO KEYVAL4L                                00190500
190600     ELSE                                                         00190600
190700         MOVE    -1    TO KEYVAL5L.                               00190700
190800 D48-EXIT-CONVERT.                                                00190800
190900     EXIT.                                                        00190900
191000*                                                                 00191000
191100 D49-SSAS-COMPLETE.                                               00191100
191200     IF -1 IS EQUAL TO KEYVAL1L OR KEYVAL2L OR KEYVAL3L           00191200
191300                                OR KEYVAL4L OR KEYVAL5L           00191300
191400         EXEC CICS SEND                                           00191400
191500                   MAP(EROR304)                                   00191500
191600                   MAPSET(DLITMS1)                                00191600
191700                   MAPONLY                                        00191700
191800                   TERMINAL                                       00191800
191900                   ERASE                                          00191900
192000                   END-EXEC                                       00192000
192100         EXEC CICS RECEIVE                                        00192100
192200                   NOHANDLE                                       00192200
192300                   END-EXEC                                       00192300
192400         EXEC CICS SEND                                           00192400
192500                   MAP(PARMMAP)                                   00192500
192600                   MAPSET(DLITMS0)                                00192600
192700                   FROM(PARMMAPO)                                 00192700
192800                   TERMINAL                                       00192800
192900                   FREEKB                                         00192900
193000                   ALARM                                          00193000
193100                   ERASE                                          00193100
193200                   CURSOR                                         00193200
193300                   END-EXEC                                       00193300
193400         GO TO D20-RECEIVE-MAP.                                   00193400
193500****************** CHECK ON THE PARAMETER COUNT ******************00193500
193600     IF SAVE-CNT IS GREATER THAN ZERO                             00193600
193700         IF SAVE-CNT IS GREATER THAN PARM-CNT                     00193700
193800             MOVE    -1    TO PARMCNTL                            00193800
193900             MOVE SCRBUFAD (14 3) TO ARROW2-ADR                   00193900
194000         ELSE                                                     00194000
194100             MOVE PARMCNTO TO PARM-CNT                            00194100
194200     ELSE                                                         00194200
194300         MOVE PARM-CNT TO PARMCNTO.                               00194300
194400     IF PARMCNTL IS EQUAL TO -1                                   00194400
194500         IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                  00194500
194600             GO TO H303-COUNT-ERROR                               00194600
194700         ELSE                                                     00194700
194800             EXEC CICS SEND                                       00194800
194900                       MAP(PARMMAP)                               00194900
195000                       MAPSET(DLITMS0)                            00195000
195100                       FROM(PARMMAPO)                             00195100
195200                       TERMINAL                                   00195200
195300                       FREEKB                                     00195300
195400                       ALARM                                      00195400
195500                       CURSOR                                     00195500
195600                       END-EXEC                                   00195600
195700             GO TO D20-RECEIVE-MAP.                               00195700
195800*                                                                 00195800
195900     IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                      00195900
196000         GO TO H300-PARM-HELP.                                    00196000
196100******************************************************************00196100
196200*    EXECUTE THE DERIVED DL/I CALL                               *00196200
196300******************************************************************00196300
196400 D50-CALL-CBLTDLI.                                                00196400
196500     MOVE   FUNCCDEI   TO FUNCHOLD.                               00196500
196600**************** PRE-FORMAT THE SEGMENT I/O AREA *****************00196600
196700     IF FUNCHOLD IS NOT EQUAL TO 'ISRT' AND 'REPL' AND 'DLET'     00196700
196800****** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'EE' *******00196800
196900         MOVE ALL 'Ó'  TO SEGM-IOA.                               00196900
197000*                                                                 00197000
197100     CALL 'CBLTDLI' USING PARM-CNT, FUNCCDEI, PCB-MASK, SEGM-IOA, 00197100
197200         SSA1-IOA, SSA2-IOA, SSA3-IOA, SSA4-IOA, SSA5-IOA.        00197200
197300*                                                                 00197300
197400 C51-EXIT-CALL.                                                   00197400
197500     GO TO E00-DSPL-RESULTS.                                      00197500
197600******************************************************************00197600
197700*    REDISPLAY AFTER RETURNING FROM RESULTS DISPLAY SCREEN       *00197700
197800******************************************************************00197800
197900 D70-REDISPLAY.                                                   00197900
198000     IF FUNCHOLD IS EQUAL TO 'GHU ' OR 'GHN ' OR 'GHNP'           00198000
198100         PERFORM E70-UPDATE-SEGM-IOA THRU E79-EXIT-UPDATE         00198100
198200         IF -1 IS EQUAL TO HEXWRDL (1 1) OR HEXWRDL (1 2)         00198200
198300                        OR HEXWRDL (1 3) OR HEXWRDL (1 4)         00198300
198400                        OR HEXWRDL (2 1) OR HEXWRDL (2 2)         00198400
198500                        OR HEXWRDL (2 3) OR HEXWRDL (2 4)         00198500
198600                        OR HEXWRDL (3 1) OR HEXWRDL (3 2)         00198600
198700                        OR HEXWRDL (3 3) OR HEXWRDL (3 4)         00198700
198800                        OR HEXWRDL (4 1) OR HEXWRDL (4 2)         00198800
198900                        OR HEXWRDL (4 3) OR HEXWRDL (4 4)         00198900
199000                        OR HEXWRDL (5 1) OR HEXWRDL (5 2)         00199000
199100                        OR HEXWRDL (5 3) OR HEXWRDL (5 4)         00199100
199200                        OR HEXWRDL (6 1) OR HEXWRDL (6 2)         00199200
199300                        OR HEXWRDL (6 3) OR HEXWRDL (6 4)         00199300
199400                        OR HEXWRDL (7 1) OR HEXWRDL (7 2)         00199400
199500                        OR HEXWRDL (7 3) OR HEXWRDL (7 4)         00199500
199600                        OR HEXWRDL (8 1) OR HEXWRDL (8 2)         00199600
199700                        OR HEXWRDL (8 3) OR HEXWRDL (8 4)         00199700
199800             SUBTRACT 8 FROM SUB-PORTION GIVING SUB-PORTION       00199800
199900             GO TO E20-LOAD-SEGMENT-IOA.                          00199900
200000*                                                                 00200000
200100 D71-HELP-RETURN.                                                 00200100
200200     EXEC CICS HANDLE AID                                         00200200
200300               PF1(D30-PROCESS-INPUT)                             00200300
200400               PF3(D90-PARM-RETURN)                               00200400
200500               PF7                                                00200500
200600               PF8                                                00200600
200700               PF13(D30-PROCESS-INPUT)                            00200700
200800               PF15(D90-PARM-RETURN)                              00200800
200900               PF19                                               00200900
201000               PF20                                               00201000
201100               CLEAR(D10-SEND-OUTPUT)                             00201100
201200               ENTER(D30-PROCESS-INPUT)                           00201200
201300               END-EXEC.                                          00201300
201400*                                                                 00201400
201500     MOVE   ZEROES   TO SAVE-CNT.                                 00201500
201600     MOVE  FLDUNBRT  TO PARMCNTA.                                 00201600
201700*                                                                 00201700
201800     EXEC CICS SEND                                               00201800
201900               MAP(PARMMAP)                                       00201900
202000               MAPSET(DLITMS0)                                    00202000
202100               FROM(PARMMAPO)                                     00202100
202200               TERMINAL                                           00202200
202300               ERASE                                              00202300
202400               END-EXEC.                                          00202400
202500*                                                                 00202500
202600     GO TO D20-RECEIVE-MAP.                                       00202600
202700******************************************************************00202700
202800*    SEND CURSOR ON UNUSED "PF" AND "PA" KEYS                    *00202800
202900******************************************************************00202900
203000 D80-SEND-CURSOR.                                                 00203000
203100     ADD  1  EIBCPOSN  GIVING CURSPOSN.                           00203100
203200     MOVE SCRRMBAD (CURSPOSN) TO CURSOR-ADR.                      00203200
203300*                                                                 00203300
203400     EXEC CICS SEND                                               00203400
203500               FROM(CURSOR-CONTROL)                               00203500
203600               LENGTH(CURS-CTL-LEN)                               00203600
203700               CTLCHAR(WRTFKFST)                                  00203700
203800               END-EXEC.                                          00203800
203900*                                                                 00203900
204000     GO TO D20-RECEIVE-MAP.                                       00204000
204100******************************************************************00204100
204200*    RETURN TO EITHER PCB STATUS DISPLAY OR PSB REQUEST SCREEN   *00204200
204300******************************************************************00204300
204400 D90-PARM-RETURN.                                                 00204400
204500     IF EIBTRNID IS EQUAL TO 'DLIS' OR 'DLUS'                     00204500
204600         GO TO C70-REDISPLAY.                                     00204600
204700*                                                                 00204700
204800     GO TO B60-SEND-OUTPUT.                                       00204800
204900/*****************************************************************00204900
205000*                                                                *00205000
205100*    DISPLAY THE RESULTS OF THE 'CALL' PROCESSING                *00205100
205200*                                                                *00205200
205300******************************************************************00205300
205400 E00-DSPL-RESULTS.                                                00205400
205500     EXEC CICS HANDLE AID                                         00205500
205600               PF1(E65-NEXT-SENTENCE)                             00205600
205700               PF3(D70-REDISPLAY)                                 00205700
205800               PF13(E65-NEXT-SENTENCE)                            00205800
205900               PF15(D70-REDISPLAY)                                00205900
206000               CLEAR(E10-PROCESS-RESULTS)                         00206000
206100               ENTER(E65-NEXT-SENTENCE)                           00206100
206200               END-EXEC.                                          00206200
206300******************************************************************00206300
206400*    PROCESS THE RESULTS OF THE 'CALL' PROCESSING                *00206400
206500******************************************************************00206500
206600 E10-PROCESS-RESULTS.                                             00206600
206700     EXEC CICS HANDLE AID                                         00206700
206800               PF7                                                00206800
206900               PF8                                                00206900
207000               PF19                                               00207000
207100               PF20                                               00207100
207200               END-EXEC.                                          00207200
207300*                                                                 00207300
207400     MOVE  LOW-VALUES  TO DSPLMAPO.                               00207400
207500     MOVE   FUNCCDEI   TO FNCHOLDO.                               00207500
207600********* INITIALIZE SCREEN WITH VARIOUS PCB INFORMATION *********00207600
207700     MOVE   RET-CODE   TO RETCODEO.                               00207700
207800     MOVE   DBD-NAME   TO DBDNAMEO.                               00207800
207900     MOVE   SEG-NAME   TO SEGNAMEO.                               00207900
208000     TRANSFORM SEGNAMEO FROM NON-DISPLAY TO '.'.                  00208000
208100     MOVE   LVL-NUMB   TO LVLNUMBO.                               00208100
208200******** INITIALIZE SCREEN FOR SEARCH ARGUMENT INFORMATION *******00208200
208300     IF PARM-CNT IS GREATER THAN 3                                00208300
208400         MOVE SSA1-IOA TO SSAIOA1O                                00208400
208500         TRANSFORM SSAIOA1O FROM NON-DISPLAY TO '.'               00208500
208600     ELSE                                                         00208600
208700         MOVE LOW-VALUES TO SSAIOA1O.                             00208700
208800     IF PARM-CNT IS GREATER THAN 4                                00208800
208900         MOVE SSA2-IOA TO SSAIOA2O                                00208900
209000         TRANSFORM SSAIOA2O FROM NON-DISPLAY TO '.'               00209000
209100     ELSE                                                         00209100
209200         MOVE LOW-VALUES TO SSAIOA2O.                             00209200
209300     IF PARM-CNT IS GREATER THAN 5                                00209300
209400         MOVE SSA3-IOA TO SSAIOA3O                                00209400
209500         TRANSFORM SSAIOA3O FROM NON-DISPLAY TO '.'               00209500
209600     ELSE                                                         00209600
209700         MOVE LOW-VALUES TO SSAIOA3O.                             00209700
209800     IF PARM-CNT IS GREATER THAN 6                                00209800
209900         MOVE SSA4-IOA TO SSAIOA4O                                00209900
210000         TRANSFORM SSAIOA4O FROM NON-DISPLAY TO '.'               00210000
210100     ELSE                                                         00210100
210200         MOVE LOW-VALUES TO SSAIOA4O.                             00210200
210300     IF PARM-CNT IS GREATER THAN 7                                00210300
210400         MOVE SSA5-IOA TO SSAIOA5O                                00210400
210500         TRANSFORM SSAIOA5O FROM NON-DISPLAY TO '.'               00210500
210600     ELSE                                                         00210600
210700         MOVE LOW-VALUES TO SSAIOA5O.                             00210700
210800********* INITIALIZE SCREEN FOR KEY FEED BACK INFORMATION ********00210800
210900     MOVE    SPACES    TO KFBAREAO.                               00210900
211000     MOVE   KFB-LENG   TO VAR-LENGTH KFBLENGO.                    00211000
211100     MOVE   KFB-AREA   TO VAR-VALUE.                              00211100
211200     TRANSFORM VAR-VALUE FROM NON-DISPLAY TO '.'.                 00211200
211300     STRING VAR-VALUE DELIMITED BY SIZE INTO KFBAREAO.            00211300
211400************* CHECK TO SEE IF A SEGMENT WAS RETURNED *************00211400
211500****** THE FOLLOWING LITERAL CONTAINS A HEX VALUE OF X'EE' *******00211500
211600     IF SEGM-IOA IS EQUAL TO ALL 'Ó'                              00211600
211700         MOVE LOW-VALUES TO SEGM-IOA                              00211700
211800         MOVE  SEGM-IOL  TO SUB-BYTE                              00211800
211900************ FIND THE LENGTH OF THE RETRIEVED SEGMENT ************00211900
212000     ELSE                                                         00212000
212100         PERFORM E99-FIND-SEGLENGO                                00212100
212200           VARYING SUB-BYTE FROM SEGM-IOL BY -1                   00212200
212300             UNTIL SUB-BYTE IS EQUAL TO ZERO                      00212300
212400               OR  SEG-BYTE (SUB-BYTE) IS NOT EQUAL TO MASK-BYTE. 00212400
212500     MOVE   SUB-BYTE   TO SEGLENGO TSSEGLEN.                      00212500
212600********* SET "SCROLL FORWARD" IF SEGMENT IS LONG ENOUGH *********00212600
212700     IF SEGLENGO IS GREATER THAN 128                              00212700
212800         EXEC CICS HANDLE AID                                     00212800
212900                   PF8(E80-SCROLL-SEGM-IOA)                       00212900
213000                   PF20(E80-SCROLL-SEGM-IOA)                      00213000
213100                   END-EXEC.                                      00213100
213200******************************************************************00213200
213300*    PROCESS SEGMENT INTO 8 16-BYTE PORTIONS                     *00213300
213400******************************************************************00213400
213500     MOVE    ZEROES    TO SUB-PORTION.                            00213500
213600 E20-LOAD-SEGMENT-IOA.                                            00213600
213700     PERFORM E30-APORTION-SEGMENT THRU E39-EXIT-APORTION          00213700
213800         VARYING SUB-LINE FROM 1 BY 1                             00213800
213900           UNTIL SUB-LINE IS GREATER THAN 8.                      00213900
214000*                                                                 00214000
214100     GO TO E50-SEND-OUTPUT.                                       00214100
214200*                                                                 00214200
214300 E30-APORTION-SEGMENT.                                            00214300
214400     ADD       1       TO SUB-PORTION.                            00214400
214500     MOVE SEG-PORTION (SUB-PORTION) TO DECODE-TO-HEX.             00214500
214600     PERFORM E31-DECODE-TO-HEX THRU E32-EXIT-DECODE               00214600
214700         VARYING SUB FROM 1 BY 1                                  00214700
214800           UNTIL SUB IS GREATER THAN 16.                          00214800
214900     GO TO E33-CONTINUE-APORTION.                                 00214900
215000*                                                                 00215000
215100 E31-DECODE-TO-HEX.                                               00215100
215200     IF ((SUB-PORTION - 1) * 16 + SUB) > SEGLENGO                 00215200
215300         MOVE  SPACES  TO HX-BYT (SUB)                            00215300
215400     ELSE                                                         00215400
215500         MOVE CH-BYT (SUB) TO CHAR-VALUE                          00215500
215600         ADD 1 HEX-VALUE GIVING SUBH                              00215600
215700         MOVE HEX-ENTRY (SUBH) TO HX-BYT (SUB).                   00215700
215800 E32-EXIT-DECODE.                                                 00215800
215900     EXIT.                                                        00215900
216000*                                                                 00216000
216100 E33-CONTINUE-APORTION.                                           00216100
216200     PERFORM E34-LOAD-LINE THRU E35-EXIT-LOAD                     00216200
216300         VARYING SUB FROM 1 BY 1                                  00216300
216400           UNTIL SUB IS GREATER THAN 4.                           00216400
216500     GO TO E36-FINISH-APORTION.                                   00216500
216600*                                                                 00216600
216700 E34-LOAD-LINE.                                                   00216700
216800     IF (FUNCHOLD IS EQUAL TO 'GHU ' OR 'GHN ' OR 'GHNP') AND     00216800
216900        (HX-WRD (SUB) IS NOT EQUAL TO SPACES)                     00216900
217000         IF HEXWRDA (SUB-LINE SUB) IS EQUAL TO LOW-VALUE          00217000
217100             MOVE FLDUNPRO TO HEXWRDA (SUB-LINE SUB).             00217100
217200     MOVE HX-WRD (SUB) TO HEXWRDO (SUB-LINE SUB).                 00217200
217300 E35-EXIT-LOAD.                                                   00217300
217400     EXIT.                                                        00217400
217500*                                                                 00217500
217600 E36-FINISH-APORTION.                                             00217600
217700     IF (FUNCHOLD IS EQUAL TO 'GHU ' OR 'GHN ' OR 'GHNP') AND     00217700
217800        (HEXWRDO (SUB-LINE 1) IS NOT EQUAL TO SPACES)             00217800
217900         MOVE FLDUNPRO TO CHDSPLA (SUB-LINE).                     00217900
218000     MOVE SEG-PORTION (SUB-PORTION) TO CHDSPLO (SUB-LINE).        00218000
218100     TRANSFORM CHDSPLO (SUB-LINE) FROM NON-DISPLAY TO '.'.        00218100
218200     TRANSFORM CHDSPLO (SUB-LINE) FROM  MASK-BYTE  TO ' '.        00218200
218300     COMPUTE OFFSETO (SUB-LINE) = (SUB-PORTION - 1) * 16.         00218300
218400     IF OFFSETO (SUB-LINE) IS GREATER THAN (SEGLENGO - 1)         00218400
218500         MOVE  SPACES  TO OFFSETI (SUB-LINE) HEXOFSI (SUB-LINE)   00218500
218600     ELSE                                                         00218600
218700         MOVE   '*'    TO ASTER1O (SUB-LINE) ASTER2O (SUB-LINE)   00218700
218800         MOVE OFFSETO (SUB-LINE) TO NUMBER-VALUE                  00218800
218900         PERFORM E37-DISPLAY-HEX-OFFSET THRU E38-EXIT-DISPLAY     00218900
219000             VARYING SUB FROM 1 BY 1                              00219000
219100               UNTIL SUB IS GREATER THAN 3.                       00219100
219200     GO TO E39-EXIT-APORTION.                                     00219200
219300*                                                                 00219300
219400 E37-DISPLAY-HEX-OFFSET.                                          00219400
219500     MOVE HEX-CHAR (SUB) TO CHAR-VALUE.                           00219500
219600     ADD  1 HEX-VALUE  GIVING SUBH.                               00219600
219700     MOVE HEX-ENTRY (SUBH) TO HEXOFFO (SUB-LINE SUB).             00219700
219800 E38-EXIT-DISPLAY.                                                00219800
219900     EXIT.                                                        00219900
220000*                                                                 00220000
220100 E39-EXIT-APORTION.                                               00220100
220200     EXIT.                                                        00220200
220300******************************************************************00220300
220400*    SEND OUTPUT MAP TO DISPLAY RESULTS OR ON 'CLEAR' AID        *00220400
220500******************************************************************00220500
220600 E50-SEND-OUTPUT.                                                 00220600
220700     IF -1 IS EQUAL TO HEXWRDL (1 1) OR HEXWRDL (1 2)             00220700
220800                    OR HEXWRDL (1 3) OR HEXWRDL (1 4)             00220800
220900                    OR HEXWRDL (2 1) OR HEXWRDL (2 2)             00220900
221000                    OR HEXWRDL (2 3) OR HEXWRDL (2 4)             00221000
221100                    OR HEXWRDL (3 1) OR HEXWRDL (3 2)             00221100
221200                    OR HEXWRDL (3 3) OR HEXWRDL (3 4)             00221200
221300                    OR HEXWRDL (4 1) OR HEXWRDL (4 2)             00221300
221400                    OR HEXWRDL (4 3) OR HEXWRDL (4 4)             00221400
221500                    OR HEXWRDL (5 1) OR HEXWRDL (5 2)             00221500
221600                    OR HEXWRDL (5 3) OR HEXWRDL (5 4)             00221600
221700                    OR HEXWRDL (6 1) OR HEXWRDL (6 2)             00221700
221800                    OR HEXWRDL (6 3) OR HEXWRDL (6 4)             00221800
221900                    OR HEXWRDL (7 1) OR HEXWRDL (7 2)             00221900
222000                    OR HEXWRDL (7 3) OR HEXWRDL (7 4)             00222000
222100                    OR HEXWRDL (8 1) OR HEXWRDL (8 2)             00222100
222200                    OR HEXWRDL (8 3) OR HEXWRDL (8 4)             00222200
222300         EXEC CICS SEND                                           00222300
222400                   MAP(EROR404)                                   00222400
222500                   MAPSET(DLITMS1)                                00222500
222600                   MAPONLY                                        00222600
222700                   TERMINAL                                       00222700
222800                   ERASE                                          00222800
222900                   END-EXEC                                       00222900
223000         EXEC CICS RECEIVE                                        00223000
223100                   NOHANDLE                                       00223100
223200                   END-EXEC                                       00223200
223300         EXEC CICS SEND                                           00223300
223400                   MAP(DSPLMAP)                                   00223400
223500                   MAPSET(DLITMS0)                                00223500
223600                   FROM(DSPLMAPO)                                 00223600
223700                   TERMINAL                                       00223700
223800                   FREEKB                                         00223800
223900                   ALARM                                          00223900
224000                   ERASE                                          00224000
224100                   CURSOR                                         00224100
224200                   END-EXEC                                       00224200
224300     ELSE                                                         00224300
224400         EXEC CICS SEND                                           00224400
224500                   MAP(DSPLMAP)                                   00224500
224600                   MAPSET(DLITMS0)                                00224600
224700                   FROM(DSPLMAPO)                                 00224700
224800                   TERMINAL                                       00224800
224900                   ERASE                                          00224900
225000                   END-EXEC                                       00225000
225100         IF UIBFCTR IS NOT EQUAL LOW-VALUES                       00225100
225200             MOVE UIBFCTR  TO CHAR-VALUE                          00225200
225300             ADD 1 HEX-VALUE GIVING SUBH                          00225300
225400             MOVE HEX-ENTRY (SUBH) TO FC-CALL FC-VALUE            00225400
225500             MOVE UIBDLTR  TO CHAR-VALUE                          00225500
225600             ADD 1 HEX-VALUE GIVING SUBH                          00225600
225700             MOVE HEX-ENTRY (SUBH) TO DL-CALL                     00225700
225800             PERFORM H01-ADJUST-SUBH THRU H01-EXIT-ADJUST         00225800
225900             MOVE SCHE-MESG-TEXT (SUBH) TO CALL-MESG              00225900
226000             EXEC CICS SEND                                       00226000
226100                       FROM(CALL-ERROR)                           00226100
226200                       LENGTH(CALL-ERR-LEN)                       00226200
226300                       CTLCHAR(WRTFKFSA)                          00226300
226400                       END-EXEC                                   00226400
226500         ELSE                                                     00226500
226600             IF EIBTRNID = 'DLIP' OR 'DLUP'                       00226600
226700                 IF RET-CODE = '  ' OR 'GA' OR 'GK'               00226700
226800                     ADD  36, KFB-LENG  GIVING TSRECLEN           00226800
226900                     MOVE PROC-OPT TO ABEND-CODE                  00226900
227000                     MOVE FUNCHOLD TO PROC-OPT                    00227000
227100                     EXEC CICS WRITEQ TS                          00227100
227200                               QUEUE(TSDLIQUE)                    00227200
227300                               FROM(PCB-MASK)                     00227300
227400                               LENGTH(TSRECLEN)                   00227400
227500                               AUXILIARY                          00227500
227600                               END-EXEC                           00227600
227700                     MOVE ABEND-CODE TO PROC-OPT                  00227700
227800                     MOVE SPACES TO ABEND-CODE                    00227800
227900                     EXEC CICS WRITEQ TS                          00227900
228000                               QUEUE(TSDLIQUE)                    00228000
228100                               FROM(SEGM-IOA)                     00228100
228200                               LENGTH(TSSEGLEN)                   00228200
228300                               AUXILIARY                          00228300
228400                               END-EXEC.                          00228400
228500******************************************************************00228500
228600*    RECEIVE INPUT MAP                                           *00228600
228700******************************************************************00228700
228800 E60-RECEIVE-MAP.                                                 00228800
228900     EXEC CICS RECEIVE                                            00228900
229000               MAP(DSPLMAP)                                       00229000
229100               MAPSET(DLITMS0)                                    00229100
229200               INTO(DSPLMAPI)                                     00229200
229300               TERMINAL                                           00229300
229400               ASIS                                               00229400
229500               END-EXEC.                                          00229500
229600*                                                                 00229600
229700     GO TO E90-SEND-CURSOR.                                       00229700
229800*                                                                 00229800
229900 E65-NEXT-SENTENCE.                                               00229900
230000     IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                      00230000
230100         IF RETCODEI IS NOT EQUAL TO '  '                         00230100
230200             GO TO H405-DLI-ERROR.                                00230200
230300*                                                                 00230300
230400     IF FUNCHOLD IS EQUAL TO 'GHU ' OR 'GHN ' OR 'GHNP'           00230400
230500         PERFORM E70-UPDATE-SEGM-IOA THRU E79-EXIT-UPDATE         00230500
230600         IF -1 IS EQUAL TO HEXWRDL (1 1) OR HEXWRDL (1 2)         00230600
230700                        OR HEXWRDL (1 3) OR HEXWRDL (1 4)         00230700
230800                        OR HEXWRDL (2 1) OR HEXWRDL (2 2)         00230800
230900                        OR HEXWRDL (2 3) OR HEXWRDL (2 4)         00230900
231000                        OR HEXWRDL (3 1) OR HEXWRDL (3 2)         00231000
231100                        OR HEXWRDL (3 3) OR HEXWRDL (3 4)         00231100
231200                        OR HEXWRDL (4 1) OR HEXWRDL (4 2)         00231200
231300                        OR HEXWRDL (4 3) OR HEXWRDL (4 4)         00231300
231400                        OR HEXWRDL (5 1) OR HEXWRDL (5 2)         00231400
231500                        OR HEXWRDL (5 3) OR HEXWRDL (5 4)         00231500
231600                        OR HEXWRDL (6 1) OR HEXWRDL (6 2)         00231600
231700                        OR HEXWRDL (6 3) OR HEXWRDL (6 4)         00231700
231800                        OR HEXWRDL (7 1) OR HEXWRDL (7 2)         00231800
231900                        OR HEXWRDL (7 3) OR HEXWRDL (7 4)         00231900
232000                        OR HEXWRDL (8 1) OR HEXWRDL (8 2)         00232000
232100                        OR HEXWRDL (8 3) OR HEXWRDL (8 4)         00232100
232200             SUBTRACT 8 FROM SUB-PORTION GIVING SUB-PORTION       00232200
232300             GO TO E20-LOAD-SEGMENT-IOA.                          00232300
232400*                                                                 00232400
232500     IF EIBAID IS EQUAL TO DFHPF1 OR DFHPF13                      00232500
232600         GO TO H400-DSPL-HELP.                                    00232600
232700*                                                                 00232700
232800     TRANSFORM FNCHOLDI FROM LOWER-CASE TO UPPER-CASE.            00232800
232900     MOVE   FNCHOLDI   TO FUNCCDEO.                               00232900
233000     PERFORM D50-CALL-CBLTDLI.                                    00233000
233100*                                                                 00233100
233200     GO TO E10-PROCESS-RESULTS.                                   00233200
233300******************************************************************00233300
233400*    PERFORM UPDATES FOR INPUT FROM SEGMENT I/O AREA             *00233400
233500******************************************************************00233500
233600 E70-UPDATE-SEGM-IOA.                                             00233600
233700     PERFORM E71-CHECK-FOR-INPUT THRU E72-EXIT-CHECK              00233700
233800         VARYING SUB-LINE FROM 1 BY 1                             00233800
233900           UNTIL SUB-LINE IS GREATER THAN 8.                      00233900
234000     GO TO E79-EXIT-UPDATE.                                       00234000
234100*                                                                 00234100
234200 E71-CHECK-FOR-INPUT.                                             00234200
234300     COMPUTE SUB-PORTION = (CHROFF1O / 16) + SUB-LINE.            00234300
234400     IF CHDSPLL (SUB-LINE) IS GREATER THAN ZERO                   00234400
234500         PERFORM E73-ADJUST-CHDSPL THRU E74-EXIT-ADJUST           00234500
234600             VARYING SUB FROM 1 BY 1                              00234600
234700               UNTIL SUB IS GREATER THAN 16                       00234700
234800         MOVE CHDSPLO (SUB-LINE) TO SEG-PORTION (SUB-PORTION).    00234800
234900     PERFORM E75-CHECK-FOR-HEXINP THRU E76-EXIT-CHECK             00234900
235000         VARYING SUB FROM 1 BY 1                                  00235000
235100           UNTIL SUB IS GREATER THAN 4.                           00235100
235200 E72-EXIT-CHECK.                                                  00235200
235300     EXIT.                                                        00235300
235400*                                                                 00235400
235500 E73-ADJUST-CHDSPL.                                               00235500
235600     IF CBYTESO (SUB-LINE SUB) = '.'                              00235600
235700*        EXAMINE NON-DISPLAY TALLYING                             00235700
235800*            UNTIL FIRST SEG-SUBPORT (SUB-PORTION SUB)            00235800
235900         MOVE  ZEROES  TO TALLY                                   00235900
236000         INSPECT NON-DISPLAY TALLYING TALLY                       00236000
236100             FOR CHARACTERS BEFORE SEG-SUBPORT (SUB-PORTION SUB)  00236100
236200         IF TALLY IS LESS THAN 66                                 00236200
236300             MOVE SEG-SUBPORT (SUB-PORTION SUB)                   00236300
236400                 TO CBYTESO (SUB-LINE SUB).                       00236400
236500 E74-EXIT-ADJUST.                                                 00236500
236600     EXIT.                                                        00236600
236700*                                                                 00236700
236800 E75-CHECK-FOR-HEXINP.                                            00236800
236900     IF HEXWRDL (SUB-LINE SUB) IS GREATER THAN ZERO               00236900
237000         TRANSFORM HEXWRDO (SUB-LINE SUB)                         00237000
237100                                     FROM LOWER-CASE TO UPPER-CASE00237100
237200         MOVE HEXWRDO (SUB-LINE SUB) TO DECODE-FROM-HEX           00237200
237300         COMPUTE SUB-BYTE =                                       00237300
237400                        ((SUB-PORTION - 1) * 16) + ((SUB * 4) - 3)00237400
237500         PERFORM E77-HEX-CONVERT THRU E78-EXIT-HEX                00237500
237600             VARYING SUB1 FROM 1 BY 1                             00237600
237700               UNTIL SUB1 IS GREATER THAN 4.                      00237700
237800 E76-EXIT-CHECK.                                                  00237800
237900     EXIT.                                                        00237900
238000*                                                                 00238000
238100 E77-HEX-CONVERT.                                                 00238100
238200     SET    HEX-SUB    TO +1.                                     00238200
238300     MOVE      1       TO SUBH.                                   00238300
238400     SEARCH HEX-ENTRY VARYING SUBH                                00238400
238500         AT END MOVE -1 TO HEXWRDL (SUB-LINE SUB)                 00238500
238600                MOVE FLDUNBRT TO HEXWRDA (SUB-LINE SUB)           00238600
238700         WHEN HEX-ENTRY (SUBH) IS EQUAL TO HX-BYTE (SUB1)         00238700
238800             SUBTRACT 1 FROM SUBH GIVING HEX-VALUE                00238800
238900             MOVE CHAR-VALUE TO SEG-BYTE (SUB-BYTE).              00238900
239000     ADD       1       TO SUB-BYTE.                               00239000
239100 E78-EXIT-HEX.                                                    00239100
239200     EXIT.                                                        00239200
239300*                                                                 00239300
239400 E79-EXIT-UPDATE.                                                 00239400
239500     EXIT.                                                        00239500
239600******************************************************************00239600
239700*    APPROPRIATELY SCROLL THE SEGMENT I/O AREA                   *00239700
239800******************************************************************00239800
239900 E80-SCROLL-SEGM-IOA.                                             00239900
240000     IF FUNCHOLD IS EQUAL TO 'GHU ' OR 'GHN ' OR 'GHNP'           00240000
240100         PERFORM E70-UPDATE-SEGM-IOA THRU E79-EXIT-UPDATE         00240100
240200         IF -1 IS EQUAL TO HEXWRDL (1 1) OR HEXWRDL (1 2)         00240200
240300                        OR HEXWRDL (1 3) OR HEXWRDL (1 4)         00240300
240400                        OR HEXWRDL (2 1) OR HEXWRDL (2 2)         00240400
240500                        OR HEXWRDL (2 3) OR HEXWRDL (2 4)         00240500
240600                        OR HEXWRDL (3 1) OR HEXWRDL (3 2)         00240600
240700                        OR HEXWRDL (3 3) OR HEXWRDL (3 4)         00240700
240800                        OR HEXWRDL (4 1) OR HEXWRDL (4 2)         00240800
240900                        OR HEXWRDL (4 3) OR HEXWRDL (4 4)         00240900
241000                        OR HEXWRDL (5 1) OR HEXWRDL (5 2)         00241000
241100                        OR HEXWRDL (5 3) OR HEXWRDL (5 4)         00241100
241200                        OR HEXWRDL (6 1) OR HEXWRDL (6 2)         00241200
241300                        OR HEXWRDL (6 3) OR HEXWRDL (6 4)         00241300
241400                        OR HEXWRDL (7 1) OR HEXWRDL (7 2)         00241400
241500                        OR HEXWRDL (7 3) OR HEXWRDL (7 4)         00241500
241600                        OR HEXWRDL (8 1) OR HEXWRDL (8 2)         00241600
241700                        OR HEXWRDL (8 3) OR HEXWRDL (8 4)         00241700
241800             SUBTRACT 8 FROM SUB-PORTION GIVING SUB-PORTION       00241800
241900             GO TO E20-LOAD-SEGMENT-IOA.                          00241900
242000*                                                                 00242000
242100     IF EIBAID IS EQUAL TO DFHPF8 OR DFHPF20                      00242100
242200**** SCROLLING FORWARD - SET "SCROLL BACKWARD" AUTOMATICALLY *****00242200
242300         EXEC CICS HANDLE AID                                     00242300
242400                   PF7(E80-SCROLL-SEGM-IOA)                       00242400
242500                   PF19(E80-SCROLL-SEGM-IOA)                      00242500
242600                   END-EXEC                                       00242600
242700         IF (CHROFF1O + 257) IS GREATER THAN SEGLENGO             00242700
242800******** IF SEGMENT NOW EXHAUSTED, RESET "SCROLL FORWARD" ********00242800
242900             EXEC CICS HANDLE AID                                 00242900
243000                       PF8                                        00243000
243100                       PF20                                       00243100
243200                       END-EXEC                                   00243200
243300         ELSE                                                     00243300
243400             NEXT SENTENCE                                        00243400
243500     ELSE                                                         00243500
243600         SUBTRACT 16 FROM SUB-PORTION GIVING SUB-PORTION          00243600
243700**** SCROLLING BACKWARD - SET "SCROLL FORWARD" AUTOMATICALLY *****00243700
243800         EXEC CICS HANDLE AID                                     00243800
243900                   PF8(E80-SCROLL-SEGM-IOA)                       00243900
244000                   PF20(E80-SCROLL-SEGM-IOA)                      00244000
244100                   END-EXEC                                       00244100
244200         IF (CHROFF1O - 129) IS LESS THAN ZERO                    00244200
244300******** IF SEGMENT AT BEGINNING, RESET "SCROLL BACKWARD" ********00244300
244400             EXEC CICS HANDLE AID                                 00244400
244500                       PF7                                        00244500
244600                       PF19                                       00244600
244700                       END-EXEC                                   00244700
244800         ELSE                                                     00244800
244900             NEXT SENTENCE.                                       00244900
245000     GO TO E20-LOAD-SEGMENT-IOA.                                  00245000
245100******************************************************************00245100
245200*    SEND CURSOR ON UNUSED "PF" AND "PA" KEYS                    *00245200
245300******************************************************************00245300
245400 E90-SEND-CURSOR.                                                 00245400
245500     ADD  1  EIBCPOSN  GIVING CURSPOSN.                           00245500
245600     MOVE SCRRMBAD (CURSPOSN) TO CURSOR-ADR.                      00245600
245700*                                                                 00245700
245800     EXEC CICS SEND                                               00245800
245900               FROM(CURSOR-CONTROL)                               00245900
246000               LENGTH(CURS-CTL-LEN)                               00246000
246100               CTLCHAR(WRTFKFST)                                  00246100
246200               END-EXEC.                                          00246200
246300*                                                                 00246300
246400 E95-EXIT-SEND.                                                   00246400
246500     GO TO E60-RECEIVE-MAP.                                       00246500
246600******************************************************************00246600
246700*    DUMMY PARAGRAPH FOR PERFORM-VARYING                         *00246700
246800******************************************************************00246800
246900 E99-FIND-SEGLENGO.                                               00246900
247000     EXIT.                                                        00247000
247100/*****************************************************************00247100
247200*                                                                *00247200
247300*    ADDITIONAL HELP DISPLAYS                                    *00247300
247400*                                                                *00247400
247500******************************************************************00247500
247600******************************************************************00247600
247700*    DISPLAY SPECIFIC MESSAGES FOR SCHEDULING ERRORS             *00247700
247800******************************************************************00247800
247900 H00-SCHE-HELP.                                                   00247900
248000     PERFORM H01-ADJUST-SUBH THRU H01-EXIT-ADJUST.                00248000
248100     GO TO H02-CONTINUE.                                          00248100
248200*                                                                 00248200
248300 H01-ADJUST-SUBH.                                                 00248300
248400     IF FC-VALUE IS EQUAL TO '0C'                                 00248400
248500         IF SUBH IS EQUAL TO 256                                  00248500
248600             MOVE  13  TO SUBH                                    00248600
248700         ELSE                                                     00248700
248800             ADD   10  TO SUBH                                    00248800
248900     ELSE                                                         00248900
249000         IF SUBH IS EQUAL TO 256                                  00249000
249100             MOVE  9   TO SUBH.                                   00249100
249200 H01-EXIT-ADJUST.                                                 00249200
249300     EXIT.                                                        00249300
249400*                                                                 00249400
249500 H02-CONTINUE.                                                    00249500
249600     MOVE SCHE-MESG-TEXT (SUBH) TO SCHE-MESG.                     00249600
249700*                                                                 00249700
249800     EXEC CICS SEND                                               00249800
249900               FROM(SCHEDULE-HELP)                                00249900
250000               LENGTH(SCH-HLP-LEN)                                00250000
250100               CTLCHAR(WRTFKFSA)                                  00250100
250200               END-EXEC.                                          00250200
250300*                                                                 00250300
250400     EXEC CICS HANDLE ABEND                                       00250400
250500               CANCEL                                             00250500
250600               END-EXEC.                                          00250600
250700*                                                                 00250700
250800     EXEC CICS RETURN                                             00250800
250900               TRANSID(EIBTRNID)                                  00250900
251000               END-EXEC.                                          00251000
251100******************************************************************00251100
251200*    DISPLAY PROGRAM HELP SCREEN                                 *00251200
251300******************************************************************00251300
251400 H100-PGRM-HELP.                                                  00251400
251500     EXEC CICS SEND                                               00251500
251600               MAP(HELP100)                                       00251600
251700               MAPSET(DLITMS1)                                    00251700
251800               MAPONLY                                            00251800
251900               TERMINAL                                           00251900
252000               ERASE                                              00252000
252100               END-EXEC.                                          00252100
252200*                                                                 00252200
252300 H100-RECEIVE.                                                    00252300
252400     EXEC CICS RECEIVE                                            00252400
252500               NOHANDLE                                           00252500
252600               END-EXEC.                                          00252600
252700*                                                                 00252700
252800     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00252800
252900                        OR DFHCLEAR OR DFHENTER                   00252900
253000         EXEC CICS SEND                                           00253000
253100                   MAP(SCHEMAP)                                   00253100
253200                   MAPSET(DLITMS0)                                00253200
253300                   FROM(SCHEMAPO)                                 00253300
253400                   TERMINAL                                       00253400
253500                   ERASE                                          00253500
253600                   END-EXEC                                       00253600
253700         GO TO B85-END-WITH-RETURN.                               00253700
253800*                                                                 00253800
253900     PERFORM E90-SEND-CURSOR.                                     00253900
254000     GO TO H100-RECEIVE.                                          00254000
254100******************************************************************00254100
254200*    DISPLAY "PCB STATUS DISPLAY" HELP                           *00254200
254300******************************************************************00254300
254400 H200-PCBS-HELP.                                                  00254400
254500     EXEC CICS SEND                                               00254500
254600               MAP(HELP200)                                       00254600
254700               MAPSET(DLITMS1)                                    00254700
254800               MAPONLY                                            00254800
254900               TERMINAL                                           00254900
255000               ERASE                                              00255000
255100               END-EXEC.                                          00255100
255200*                                                                 00255200
255300 H200-RECEIVE.                                                    00255300
255400     EXEC CICS RECEIVE                                            00255400
255500               NOHANDLE                                           00255500
255600               END-EXEC.                                          00255600
255700*                                                                 00255700
255800     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00255800
255900                        OR DFHCLEAR                               00255900
256000         GO TO C70-REDISPLAY.                                     00256000
256100     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00256100
256200                        OR DFHENTER                               00256200
256300         GO TO H201-PCBS-HELP.                                    00256300
256400*                                                                 00256400
256500     PERFORM E90-SEND-CURSOR.                                     00256500
256600     GO TO H200-RECEIVE.                                          00256600
256700******************************************************************00256700
256800 H201-PCBS-HELP.                                                  00256800
256900     EXEC CICS SEND                                               00256900
257000               MAP(HELP201)                                       00257000
257100               MAPSET(DLITMS1)                                    00257100
257200               MAPONLY                                            00257200
257300               TERMINAL                                           00257300
257400               ERASE                                              00257400
257500               END-EXEC.                                          00257500
257600*                                                                 00257600
257700 H201-RECEIVE.                                                    00257700
257800     EXEC CICS RECEIVE                                            00257800
257900               NOHANDLE                                           00257900
258000               END-EXEC.                                          00258000
258100*                                                                 00258100
258200     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00258200
258300                        OR DFHCLEAR OR DFHENTER                   00258300
258400         GO TO C70-REDISPLAY.                                     00258400
258500     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00258500
258600         GO TO H200-PCBS-HELP.                                    00258600
258700*                                                                 00258700
258800     PERFORM E90-SEND-CURSOR.                                     00258800
258900     GO TO H201-RECEIVE.                                          00258900
259000******************************************************************00259000
259100*    DISPLAY "PARMS REQUEST SCREEN" HELP                         *00259100
259200******************************************************************00259200
259300 H300-PARM-HELP.                                                  00259300
259400     EXEC CICS SEND                                               00259400
259500               MAP(HELP300)                                       00259500
259600               MAPSET(DLITMS1)                                    00259600
259700               MAPONLY                                            00259700
259800               TERMINAL                                           00259800
259900               ERASE                                              00259900
260000               END-EXEC.                                          00260000
260100*                                                                 00260100
260200 H300-RECEIVE.                                                    00260200
260300     EXEC CICS RECEIVE                                            00260300
260400               NOHANDLE                                           00260400
260500               END-EXEC.                                          00260500
260600*                                                                 00260600
260700     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00260700
260800                        OR DFHCLEAR                               00260800
260900         GO TO D71-HELP-RETURN.                                   00260900
261000     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00261000
261100                        OR DFHENTER                               00261100
261200         GO TO H301-PARM-HELP.                                    00261200
261300*                                                                 00261300
261400     PERFORM E90-SEND-CURSOR.                                     00261400
261500     GO TO H300-RECEIVE.                                          00261500
261600******************************************************************00261600
261700 H301-PARM-HELP.                                                  00261700
261800     EXEC CICS SEND                                               00261800
261900               MAP(HELP301)                                       00261900
262000               MAPSET(DLITMS1)                                    00262000
262100               MAPONLY                                            00262100
262200               TERMINAL                                           00262200
262300               ERASE                                              00262300
262400               END-EXEC.                                          00262400
262500*                                                                 00262500
262600 H301-RECEIVE.                                                    00262600
262700     EXEC CICS RECEIVE                                            00262700
262800               NOHANDLE                                           00262800
262900               END-EXEC.                                          00262900
263000*                                                                 00263000
263100     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00263100
263200                        OR DFHCLEAR                               00263200
263300         GO TO D71-HELP-RETURN.                                   00263300
263400     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00263400
263500         GO TO H300-PARM-HELP.                                    00263500
263600     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00263600
263700                        OR DFHENTER                               00263700
263800         GO TO H302-PARM-HELP.                                    00263800
263900*                                                                 00263900
264000     PERFORM E90-SEND-CURSOR.                                     00264000
264100     GO TO H301-RECEIVE.                                          00264100
264200******************************************************************00264200
264300 H302-PARM-HELP.                                                  00264300
264400     EXEC CICS SEND                                               00264400
264500               MAP(HELP302)                                       00264500
264600               MAPSET(DLITMS1)                                    00264600
264700               MAPONLY                                            00264700
264800               TERMINAL                                           00264800
264900               ERASE                                              00264900
265000               END-EXEC.                                          00265000
265100*                                                                 00265100
265200 H302-RECEIVE.                                                    00265200
265300     EXEC CICS RECEIVE                                            00265300
265400               NOHANDLE                                           00265400
265500               END-EXEC.                                          00265500
265600*                                                                 00265600
265700     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00265700
265800                        OR DFHCLEAR OR DFHENTER                   00265800
265900         GO TO D71-HELP-RETURN.                                   00265900
266000     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00266000
266100         GO TO H301-PARM-HELP.                                    00266100
266200*                                                                 00266200
266300     PERFORM E90-SEND-CURSOR.                                     00266300
266400     GO TO H302-RECEIVE.                                          00266400
266500******************************************************************00266500
266600*    DISPLAY ERROR DESCRIPTION FOR DL/I "(COUNT)" FIELD          *00266600
266700******************************************************************00266700
266800 H303-COUNT-ERROR.                                                00266800
266900     EXEC CICS SEND                                               00266900
267000               MAP(EROR303)                                       00267000
267100               MAPSET(DLITMS1)                                    00267100
267200               MAPONLY                                            00267200
267300               TERMINAL                                           00267300
267400               ERASE                                              00267400
267500               END-EXEC.                                          00267500
267600*                                                                 00267600
267700     EXEC CICS SEND                                               00267700
267800               FROM(ERROR2-POINTER1)                              00267800
267900               LENGTH(ERR2-PTR-LEN1)                              00267900
268000               CTLCHAR(WRTLKFRS)                                  00268000
268100               END-EXEC.                                          00268100
268200*                                                                 00268200
268300     EXEC CICS SEND                                               00268300
268400               FROM(ERROR2-POINTER2)                              00268400
268500               LENGTH(ERR2-PTR-LEN2)                              00268500
268600               CTLCHAR(WRTLKFRS)                                  00268600
268700               END-EXEC.                                          00268700
268800*                                                                 00268800
268900     EXEC CICS SEND                                               00268900
269000               FROM(ERROR2-POINTER3)                              00269000
269100               LENGTH(ERR2-PTR-LEN3)                              00269100
269200               CTLCHAR(WRTLKFRS)                                  00269200
269300               END-EXEC.                                          00269300
269400*                                                                 00269400
269500     EXEC CICS SEND                                               00269500
269600               FROM(ERROR2-POINTER4)                              00269600
269700               LENGTH(ERR2-PTR-LEN4)                              00269700
269800               CTLCHAR(WRTLKFRS)                                  00269800
269900               END-EXEC.                                          00269900
270000*                                                                 00270000
270100     EXEC CICS SEND                                               00270100
270200               FROM(ERROR2-POINTER)                               00270200
270300               LENGTH(ERR2-PTR-LEN)                               00270300
270400               CTLCHAR(WRTFKFRA)                                  00270400
270500               END-EXEC.                                          00270500
270600*                                                                 00270600
270700 H303-RECEIVE.                                                    00270700
270800     EXEC CICS RECEIVE                                            00270800
270900               NOHANDLE                                           00270900
271000               END-EXEC.                                          00271000
271100*                                                                 00271100
271200     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00271200
271300                        OR DFHCLEAR OR DFHENTER                   00271300
271400         GO TO D71-HELP-RETURN.                                   00271400
271500*                                                                 00271500
271600     PERFORM E90-SEND-CURSOR.                                     00271600
271700     GO TO H303-RECEIVE.                                          00271700
271800******************************************************************00271800
271900*    DISPLAY ERROR DESCRIPTION FOR DL/I "PCB" FIELD              *00271900
272000******************************************************************00272000
272100 H304-PCB-ERROR.                                                  00272100
272200     EXEC CICS SEND                                               00272200
272300               MAP(EROR304)                                       00272300
272400               MAPSET(DLITMS1)                                    00272400
272500               MAPONLY                                            00272500
272600               TERMINAL                                           00272600
272700               ERASE                                              00272700
272800               END-EXEC.                                          00272800
272900*                                                                 00272900
273000     EXEC CICS SEND                                               00273000
273100               FROM(ERROR2-POINTER1)                              00273100
273200               LENGTH(ERR2-PTR-LEN1)                              00273200
273300               CTLCHAR(WRTLKFRS)                                  00273300
273400               END-EXEC.                                          00273400
273500*                                                                 00273500
273600     EXEC CICS SEND                                               00273600
273700               FROM(ERROR2-POINTER2)                              00273700
273800               LENGTH(ERR2-PTR-LEN2)                              00273800
273900               CTLCHAR(WRTLKFRS)                                  00273900
274000               END-EXEC.                                          00274000
274100*                                                                 00274100
274200     EXEC CICS SEND                                               00274200
274300               FROM(ERROR2-POINTER3)                              00274300
274400               LENGTH(ERR2-PTR-LEN3)                              00274400
274500               CTLCHAR(WRTLKFRS)                                  00274500
274600               END-EXEC.                                          00274600
274700*                                                                 00274700
274800     EXEC CICS SEND                                               00274800
274900               FROM(ERROR2-POINTER4)                              00274900
275000               LENGTH(ERR2-PTR-LEN4)                              00275000
275100               CTLCHAR(WRTLKFRS)                                  00275100
275200               END-EXEC.                                          00275200
275300*                                                                 00275300
275400     EXEC CICS SEND                                               00275400
275500               FROM(ERROR3-POINTER5)                              00275500
275600               LENGTH(ERR3-PTR-LEN5)                              00275600
275700               CTLCHAR(WRTLKFRS)                                  00275700
275800               END-EXEC.                                          00275800
275900*                                                                 00275900
276000     EXEC CICS SEND                                               00276000
276100               FROM(ERROR3-POINTER6)                              00276100
276200               LENGTH(ERR3-PTR-LEN6)                              00276200
276300               CTLCHAR(WRTLKFRS)                                  00276300
276400               END-EXEC.                                          00276400
276500*                                                                 00276500
276600     EXEC CICS SEND                                               00276600
276700               FROM(ERROR3-POINTER)                               00276700
276800               LENGTH(ERR3-PTR-LEN)                               00276800
276900               CTLCHAR(WRTFKFRA)                                  00276900
277000               END-EXEC.                                          00277000
277100*                                                                 00277100
277200 H304-RECEIVE.                                                    00277200
277300     EXEC CICS RECEIVE                                            00277300
277400               NOHANDLE                                           00277400
277500               END-EXEC.                                          00277500
277600*                                                                 00277600
277700     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00277700
277800                        OR DFHCLEAR OR DFHENTER                   00277800
277900         GO TO D71-HELP-RETURN.                                   00277900
278000*                                                                 00278000
278100     PERFORM E90-SEND-CURSOR.                                     00278100
278200     GO TO H304-RECEIVE.                                          00278200
278300******************************************************************00278300
278400*    DISPLAY "RESULTS DISPLAY SCREEN" HELP                       *00278400
278500******************************************************************00278500
278600 H400-DSPL-HELP.                                                  00278600
278700     EXEC CICS SEND                                               00278700
278800               MAP(HELP400)                                       00278800
278900               MAPSET(DLITMS1)                                    00278900
279000               MAPONLY                                            00279000
279100               TERMINAL                                           00279100
279200               ERASE                                              00279200
279300               END-EXEC.                                          00279300
279400*                                                                 00279400
279500 H400-RECEIVE.                                                    00279500
279600     EXEC CICS RECEIVE                                            00279600
279700               NOHANDLE                                           00279700
279800               END-EXEC.                                          00279800
279900*                                                                 00279900
280000     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00280000
280100                        OR DFHCLEAR                               00280100
280200         GO TO E00-DSPL-RESULTS.                                  00280200
280300     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00280300
280400                        OR DFHENTER                               00280400
280500         GO TO H401-DSPL-HELP.                                    00280500
280600*                                                                 00280600
280700     PERFORM E90-SEND-CURSOR.                                     00280700
280800     GO TO H400-RECEIVE.                                          00280800
280900******************************************************************00280900
281000 H401-DSPL-HELP.                                                  00281000
281100     EXEC CICS SEND                                               00281100
281200               MAP(HELP401)                                       00281200
281300               MAPSET(DLITMS1)                                    00281300
281400               MAPONLY                                            00281400
281500               TERMINAL                                           00281500
281600               ERASE                                              00281600
281700               END-EXEC.                                          00281700
281800*                                                                 00281800
281900 H401-RECEIVE.                                                    00281900
282000     EXEC CICS RECEIVE                                            00282000
282100               NOHANDLE                                           00282100
282200               END-EXEC.                                          00282200
282300*                                                                 00282300
282400     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00282400
282500                        OR DFHCLEAR                               00282500
282600         GO TO E00-DSPL-RESULTS.                                  00282600
282700     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00282700
282800         GO TO H400-DSPL-HELP.                                    00282800
282900     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00282900
283000                        OR DFHENTER                               00283000
283100         GO TO H402-DSPL-HELP.                                    00283100
283200*                                                                 00283200
283300     PERFORM E90-SEND-CURSOR.                                     00283300
283400     GO TO H401-RECEIVE.                                          00283400
283500******************************************************************00283500
283600 H402-DSPL-HELP.                                                  00283600
283700     EXEC CICS SEND                                               00283700
283800               MAP(HELP402)                                       00283800
283900               MAPSET(DLITMS1)                                    00283900
284000               MAPONLY                                            00284000
284100               TERMINAL                                           00284100
284200               ERASE                                              00284200
284300               END-EXEC.                                          00284300
284400*                                                                 00284400
284500 H402-RECEIVE.                                                    00284500
284600     EXEC CICS RECEIVE                                            00284600
284700               NOHANDLE                                           00284700
284800               END-EXEC.                                          00284800
284900*                                                                 00284900
285000     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00285000
285100                        OR DFHCLEAR                               00285100
285200         GO TO E00-DSPL-RESULTS.                                  00285200
285300     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00285300
285400         GO TO H401-DSPL-HELP.                                    00285400
285500     IF EIBAID IS EQUAL TO DFHPF8   OR DFHPF20                    00285500
285600                        OR DFHENTER                               00285600
285700         GO TO H403-DSPL-HELP.                                    00285700
285800*                                                                 00285800
285900     PERFORM E90-SEND-CURSOR.                                     00285900
286000     GO TO H402-RECEIVE.                                          00286000
286100******************************************************************00286100
286200 H403-DSPL-HELP.                                                  00286200
286300     EXEC CICS SEND                                               00286300
286400               MAP(HELP403)                                       00286400
286500               MAPSET(DLITMS1)                                    00286500
286600               MAPONLY                                            00286600
286700               TERMINAL                                           00286700
286800               ERASE                                              00286800
286900               END-EXEC.                                          00286900
287000*                                                                 00287000
287100 H403-RECEIVE.                                                    00287100
287200     EXEC CICS RECEIVE                                            00287200
287300               NOHANDLE                                           00287300
287400               END-EXEC.                                          00287400
287500*                                                                 00287500
287600     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00287600
287700                        OR DFHCLEAR OR DFHENTER                   00287700
287800         GO TO E00-DSPL-RESULTS.                                  00287800
287900     IF EIBAID IS EQUAL TO DFHPF7   OR DFHPF19                    00287900
288000         GO TO H402-DSPL-HELP.                                    00288000
288100*                                                                 00288100
288200     PERFORM E90-SEND-CURSOR.                                     00288200
288300     GO TO H403-RECEIVE.                                          00288300
288400******************************************************************00288400
288500*    DISPLAY ERROR DESCRIPTION FOR DL/I STATUS CODE              *00288500
288600******************************************************************00288600
288700 H405-DLI-ERROR.                                                  00288700
288800     MOVE    RET-CODE    TO XX-CODE.                              00288800
288900     IF RET-CODE = SPACES                                         00288900
289000         MOVE SAVE-CODE  TO RET-CODE.                             00289000
289100*                                                                 00289100
289200     EXEC CICS SEND                                               00289200
289300               MAP(HELP4XX)                                       00289300
289400               MAPSET(DLITMS2)                                    00289400
289500               MAPONLY                                            00289500
289600               TERMINAL                                           00289600
289700               ERASE                                              00289700
289800               END-EXEC.                                          00289800
289900*                                                                 00289900
290000 H405-RECEIVE.                                                    00290000
290100     EXEC CICS RECEIVE                                            00290100
290200               NOHANDLE                                           00290200
290300               END-EXEC.                                          00290300
290400*                                                                 00290400
290500     IF EIBAID IS EQUAL TO DFHPF3   OR DFHPF15                    00290500
290600                        OR DFHCLEAR OR DFHENTER                   00290600
290700         GO TO E00-DSPL-RESULTS.                                  00290700
290800*                                                                 00290800
290900     PERFORM E90-SEND-CURSOR.                                     00290900
291000     GO TO H405-RECEIVE.                                          00291000
291100/*****************************************************************00291100
291200*                                                                *00291200
291300*    DUMMY "STOP RUN" TO AVOID COMPILER MESSAGE                  *00291300
291400*                                                                *00291400
291500******************************************************************00291500
291600 Z00-END-OF-PROGRAM.                                              00291600
291700     STOP RUN.                                                    00291700
291800                                                                  00291800
