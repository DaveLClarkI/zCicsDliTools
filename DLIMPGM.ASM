DLIM     TITLE 'START/STOP DL/I DATA BASES ON-LINE'
*---------------------------------------------------------------------*
* MODULE NAME - DLISTRT                                               *
* DESCRIPTIVE NAME - START/STOP DL/I DATA BASES ON-LINE               *
* SYSTEM COMPONENT - 0.0                                              *
* AUTHOR - LARSEN E. WHIPSNADE                                        *
* STATUS - VERSION 1 MODIFICATION LEVEL 1                             *
* FUNCTION - START OR STOP A DL/I DATA BASE FOR ON-LINE ACCESS.       *
*                                                                     *
* DEPENDENCIES - REQUIRES DL/I NUCLEUS DLZNUC IN CICS/VS.             *
*        A DFHPC TYPE=LINK TO INVOKE THIS MODULE.                     *
*        REQUIRES A TWA OF AT LEAST 288 BYTES.                        *
*                                                                     *
* RESTRICTIONS - NONE.                                                *
*                                                                     *
* ENTRY POINT - DLISTRT                                               *
*                                                                     *
* LINKAGE - CICS/VS LINK WITH PARAMETERS PASSED IN:                   *
*        1. TERMINAL I/O AREA (DFHTIOA)                               *
*                                                                     *
* INPUT PARAMETERS:                                                   *
*        1. TIOA - SEE FUNCTION ABOVE                                 *
*                                                                     *
* OUTPUT PARAMETERS -                                                 *
*        1. NONE.                                                     *
*                                                                     *
* DSECTS -                                                            *
*        1. DFHCSADS                                                  *
*        2. DFHTCADS                                                  *
*        3. DFHTCTTE                                                  *
*        4. DFHTIOA                                                   *
*        5. DFHFCTDS                                                  *
*                                                                     *
* MACROS - STRUCTURED PROGRAMMING MACROS                              *
*        DFHTC,DFHSC,DFHTS,DFHDC,DFHPC                                *
*---------------------------------------------------------------------*
         SPACE
* MAINTENANCE RECORD:
* D A T E     M A I N T E N A N C E   P E R F O R M E D    B Y
* 11/04/77    INITIAL DESIGN AND CODING  V01M01     LARSEN E. WHIPSNADE
* 11/07/77    CORRECTION FOR TERMINAL I/O AREA       GEORGE C. MCDANIEL
* 11/30/77    STOP NAME SCAN AT CONSOLE EOB          GEORGE C. MCDANIEL
* 12/19/78    SET FCT STATUS FOR SECONDARY INDICES   D.M.LANEY
* 05/10/79    REMOVE STARTING SBA SEQUENCE           D.M.LANEY
* 11/04/81    CONVERTED FROM SUTLPGM MACRO           D.M.LANEY
         SPACE 2
         PRINT OFF
         EJECT
         COPY  DFHCSADS
         PRINT ON
         EJECT
         DFHTCA CICSYST=YES
         PRINT OFF
         EJECT
         COPY  DFHTCTTE
         EJECT
         COPY  DFHTIOA
         PRINT ON
         EJECT
         COPY  DFHFCTDS
         PRINT ON
         EJECT
         STARTPGM NAME=DLISTRT,VERMOD=0101,TYPE=CICS
FCTDSBAR EQU   8
         SPACE
* INSURE DBD NAME ENTERED
         IF    TIOADBA,EQ,X'11'
         THEN                     SBA SEQUENCE PRECEEDS REQUEST
         MVC   TIOADBA(12),TIOADBA+3  MOVE TERMINAL DATA OVER 3 PLACES
         LH    R1,TIOATDL
         SH    R1,=AL2(3)         SUBTRACT LENGTH OF SBA SEQUENCE
         STH   R1,TIOATDL
         ENDIF
         MVC   FUNCTION,TIOADBA
         MVC   CODE1,=C'00'
         MVC   CODE2,=C'00'
         MVC   STATUS,=C'SUCCESS'
         MVC   DBDNAME,=CL8'@@@@@@@D' DEFAULT DBD NAME
         IF    TIOATDL,(GT,CLC),=AL2(5)  CHECK FOR DBDNAME
         THEN
         LA    R1,TIOADBA+5       POINT TO START OF DBDNAME
         LA    R2,DBDNAME         POINT TO DEFAULT DBD NAME
         LA    R3,7               MAXIMUM DBD NAME LENGTH
         DOWHILE 0(R1),NE,X'00',AND,R3,NOTZERO
         IF    0(R1),NE,X'E0'     CHECK FOR CONSOLE EOB
         THEN                     VALID CHARACTER
         MVC   0(1,R2),0(R1)      MOVE CHARACTER
         LA    R1,1(R1)           POINT TO NEXT INPUT POSITION
         LA    R2,1(R2)           POINT TO NEXT OUTPUT POSITION
         BCTR  R3,0               DECREMENT COUNT BY ONE
         ELSE                     CONSOLE EOB SYMBOL FOUND
         LA    R3,0               STOP MOVE ROUTINE
         ENDIF                    CHECK FOR CONSOLE EOB
         ENDDO
         SPACE
* PERFORM REQUESTED FUNCTION
         CALLDLI ASMTDLI,(SCHEDULE,SYSTEMDL,PASSWORD)
         CALLDLI ASMTDLI,(FUNCTION,DBDNAME)
         SPACE
* CHECK RETURN STATUS FROM SYSTEM CALL
         IF    TCAFCTR,NE,X'00'   CHECK FOR SUCCESS
         THEN
         MVC   STATUS,=C'FAILURE'
         MVC   CODE11,TCAFCTR
         MVC   CODE12,TCAFCTR
         PACK  CODE11,CODE11
         NC    CODE11(2),=X'0F0F'
         TR    CODE11(2),TRNSTAB  TRANSLATE TO CHARACTER
         MVC   CODE21,TCADLTR
         MVC   CODE22,TCADLTR
         PACK  CODE21,CODE21
         NC    CODE21(2),=X'0F0F'
         TR    CODE21(2),TRNSTAB  TRANSLATE TO CHARACTER
         ELSE                     SET ON INDICATORS IN FCT
         L     FCTDSBAR,CSAFCTBA  LOCATE FILE CONTROL TABLE
         MVC   DBDPREFX,DBDNAME   SAVE PREFIX
         LA    R2,7               LENGTH OF DB PREFIX
         LA    R3,DBDPREFX        POINT TO DBD PREFIX
         DOUNTIL R2,ZERO
         IF    0(R3),EQ,C'@'
         THEN
         MVI   0(R3),C' '         REPLACE @ CHARACTERS WITH BLANKS
         ENDIF
         LA    R3,1(R3)
         BCTR  R2,0
         ENDDO
         DOWHILE DBDPREFX,(NE,CLC),FCTDSID,AND,FCTDSID,NE,X'FF'
         AH    FCTDSBAR,FCTDSTEL  LOCATE NEXT ENTRY
         ENDDO
         IF    FCTDSID,NE,X'FF'   CHECK FOR ENTRY FOUND
         THEN
         IF    STRT,(EQ,CLC),TIOADBA CHECK FOR START
         THEN
         OI    FCTDSVR1,FCTRDIM+FCTWRIM+FCTUPDIM+FCTADDIM+FCTOPNIM
         OI    FCTDSVR2,FCTEXCIM
         ELSE
         NI    FCTDSVR1,255-FCTRDIM-FCTWRIM-FCTUPDIM-FCTADDIM-FCTOPNIM
         NI    FCTDSVR2,255-FCTEXCIM
         ENDIF                    CHECK FOR START
         ENDIF                    CHECK FOR ENTRY FOUND
         ENDIF                    CHECK FOR SUCCESS
         ELSE                     NO DBD NAME
         MVC   DBDNAME,=C'UNKNOWN'
         ENDIF                    CHECK FOR DBD NAME ENTERED
* WRITE RESPONSE TO TERMINAL
         MVC   FUNCTION,TIOADBA   INSURE WE HAVE FUNCTION
         DFHSC TYPE=FREEMAIN,RELEASE=ALL
         DFHSC TYPE=GETMAIN,CLASS=TERMINAL,NUMBYTE=L'STATMSG,INITIMG=00
         L     TIOABAR,TCASCSA    LOCATE NEW TERMINAL I/O AREA
         MVC   TIOATDL,=AL2(L'STATMSG)
         MVC   TIOADBA(L'STATMSG),STATMSG
         MVC   TIOADBA(L'FUNCTION),FUNCTION
         MVC   TIOADBA+STATDBD(8),DBDNAME
         MVC   TIOADBA+ENDSTAT(L'STATUS),STATUS
         MVC   TIOADBA+STACODE1(2),CODE1
         MVC   TIOADBA+STACODE2(2),CODE2
         ST    TIOABAR,TCTTEDA    TELL TCP WHERE TIOA IS...
         DFHTC TYPE=(ERASE,WRITE)
         SPACE
         ENDPGM
         TITLE 'DLISTRT - PROGRAM LITERALS AND CONSTANTS'
***********************************************************************
*   L I T E R A L S   A N D   C O N S T A N T S
***********************************************************************
         LTORG
STRT     DC    C'STRT'
SCHEDULE DC    CL4'PCB'
SYSTEMDL DC    CL8'SYSTEMDL'
PASSWORD DC    C'DLZPASS1'
STATMSG  DC    C'STRT UNKNOWN  - OPERATION IS A FAILURE - CODE 00/00'
STATDBD  EQU   5
ENDSTAT  EQU   31
STACODE1 EQU   46
STACODE2 EQU   49
TRNSTAB  DC    C'0123456789ABCDEF'
         TITLE 'DLISTRT - PROGRAM DSECTS'
***********************************************************************
* PROGRAM DSECTS
***********************************************************************
         SPACE
* T R A N S A C T I O N   W O R K   A R E A
DFHTCADY DSECT                     RE-INVOKE DSECT
STATUS   DS    CL7                CALL END STATUS
FUNCTION DS    CL4                DL/I FUNCTION
DBDPREFX DS    CL7                DATA BASE NAME PREFIX
CODE1    DS    0CL2               TCAFCTR RETURN CODE
CODE11   DS    C
CODE12   DS    C
CODE2    DS    0CL2               TCADLTR RETURN CODE
CODE21   DS    C
CODE22   DS    C
         DS    0D                 FOR ALIGNMENT
DBDNAME  DS    CL8                DBD NAME TO BE STARTED/STOPPED
VSAMRET  DS    F                  OPEN REGISTER 15 RETURN CODE
ACBADR1  DS    F                  POINTER TO ACB
ACBADR2  DS    F                  POINTER TO SECOND ACB IF HISAM
TWALEN   EQU   *-TWACOBA
         END   DLISTRT
