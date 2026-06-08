.MODEL SMALL
.STACK 100H

.DATA
welcomeMsg DB 13,10,'================================================',13,10
           DB '              SECURE MINI ATM SYSTEM',13,10
           DB '================================================',13,10
           DB '        Fast | Simple | Secure Banking',13,10
           DB '================================================',13,10
           DB '        Press any key to continue...$'

loginMsg DB 13,10,'================================================',13,10
         DB '                    USER LOGIN',13,10
         DB '================================================',13,10
         DB '        Enter 4-Digit PIN: $'

accessGranted DB 13,10,13,10,'Access Granted! Welcome to ATM System.$'
wrongPin DB 13,10,13,10,'Invalid PIN! Try Again.$'

lockedMsg DB 13,10,'================================================',13,10
          DB '                 ACCOUNT LOCKED',13,10
          DB '================================================',13,10
          DB '      Too many wrong attempts. Contact bank.$'

menuMsg DB 13,10,'================================================',13,10
        DB '              SECURE ATM MAIN MENU',13,10
        DB '================================================',13,10
        DB '        1. Check Balance',13,10
        DB '        2. Deposit Money',13,10
        DB '        3. Withdraw Money',13,10
        DB '        4. Mini Statement',13,10
        DB '        5. Change PIN',13,10
        DB '        6. Exit',13,10
        DB '================================================',13,10
        DB '        Enter Your Choice: $'

balanceMsg DB 13,10,'Current Balance: Rs. $'
depositMsg DB 13,10,'Enter Amount to Deposit: Rs. $'
depositSuccess DB 13,10,'Amount Deposited Successfully.$'

withdrawMsg DB 13,10,'Enter Amount to Withdraw: Rs. $'
withdrawSuccess DB 13,10,'Amount Withdrawn Successfully.$'
insufficientMsg DB 13,10,'Transaction Failed! Insufficient Balance.$'

statementMsg DB 13,10,'================================================',13,10
             DB '                 MINI STATEMENT',13,10
             DB '================================================',13,10,'$'

lastDepositMsg DB 'Last Deposit   : Rs. $'
lastWithdrawMsg DB 13,10,'Last Withdrawal: Rs. $'
currentBalMsg DB 13,10,'Current Balance: Rs. $'

changePinMsg DB 13,10,'Enter Current PIN: $'
newPinMsg DB 13,10,'Enter New 4-Digit PIN: $'
pinChangedMsg DB 13,10,'PIN Changed Successfully.$'
pinErrorMsg DB 13,10,'Current PIN is Incorrect.$'

invalidChoice DB 13,10,'Invalid Choice! Please Try Again.$'

exitMsg DB 13,10,'================================================',13,10
        DB '            THANK YOU FOR USING ATM',13,10
        DB '================================================',13,10
        DB '              Have a Nice Day!$'

pressKey DB 13,10,13,10,'Press any key to continue...$'

correctPIN DB '1','2','3','4'
enteredPIN DB 4 DUP(?)

balance DW 15000
lastDeposit DW 0
lastWithdraw DW 0
attempts DB 3
tempAmount DW 0

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    CALL ClearScreen
    LEA DX, welcomeMsg
    CALL PrintString
    CALL WaitKey

LOGIN_SCREEN:
    CALL ClearScreen
    LEA DX, loginMsg
    CALL PrintString

    CALL ReadPINMasked
    CALL ComparePIN

    CMP AL, 1
    JNE PIN_FAILED
    JMP LOGIN_SUCCESS

PIN_FAILED:
    DEC attempts
    LEA DX, wrongPin
    CALL PrintString
    CALL WaitKey

    CMP attempts, 0
    JE LOCK_ACCOUNT
    JMP LOGIN_SCREEN

LOCK_ACCOUNT:
    CALL ClearScreen
    LEA DX, lockedMsg
    CALL PrintString
    CALL WaitKey
    JMP EXIT_PROGRAM

LOGIN_SUCCESS:
    LEA DX, accessGranted
    CALL PrintString
    CALL WaitKey

MAIN_MENU:
    CALL ClearScreen
    LEA DX, menuMsg
    CALL PrintString

    MOV AH, 01H
    INT 21H

    CMP AL, '1'
    JNE CHECK_2
    JMP CHECK_BALANCE

CHECK_2:
    CMP AL, '2'
    JNE CHECK_3
    JMP DEPOSIT_MONEY

CHECK_3:
    CMP AL, '3'
    JNE CHECK_4
    JMP WITHDRAW_MONEY

CHECK_4:
    CMP AL, '4'
    JNE CHECK_5
    JMP MINI_STATEMENT

CHECK_5:
    CMP AL, '5'
    JNE CHECK_6
    JMP CHANGE_PIN

CHECK_6:
    CMP AL, '6'
    JNE WRONG_CHOICE
    JMP EXIT_PROGRAM

WRONG_CHOICE:
    LEA DX, invalidChoice
    CALL PrintString
    CALL WaitKey
    JMP MAIN_MENU

CHECK_BALANCE:
    CALL ClearScreen
    LEA DX, balanceMsg
    CALL PrintString
    MOV AX, balance
    CALL PrintNumber
    CALL WaitKey
    JMP MAIN_MENU

DEPOSIT_MONEY:
    CALL ClearScreen
    LEA DX, depositMsg
    CALL PrintString

    CALL ReadNumber
    MOV tempAmount, AX
    MOV lastDeposit, AX

    ADD balance, AX

    LEA DX, depositSuccess
    CALL PrintString

    LEA DX, balanceMsg
    CALL PrintString
    MOV AX, balance
    CALL PrintNumber

    CALL WaitKey
    JMP MAIN_MENU

WITHDRAW_MONEY:
    CALL ClearScreen
    LEA DX, withdrawMsg
    CALL PrintString

    CALL ReadNumber
    MOV tempAmount, AX
    MOV BX, AX

    CMP balance, BX
    JAE WITHDRAW_OK
    JMP NOT_ENOUGH_BALANCE

WITHDRAW_OK:
    SUB balance, BX
    MOV lastWithdraw, BX

    LEA DX, withdrawSuccess
    CALL PrintString

    LEA DX, balanceMsg
    CALL PrintString
    MOV AX, balance
    CALL PrintNumber

    CALL WaitKey
    JMP MAIN_MENU

NOT_ENOUGH_BALANCE:
    LEA DX, insufficientMsg
    CALL PrintString
    CALL WaitKey
    JMP MAIN_MENU

MINI_STATEMENT:
    CALL ClearScreen
    LEA DX, statementMsg
    CALL PrintString

    LEA DX, lastDepositMsg
    CALL PrintString
    MOV AX, lastDeposit
    CALL PrintNumber

    LEA DX, lastWithdrawMsg
    CALL PrintString
    MOV AX, lastWithdraw
    CALL PrintNumber

    LEA DX, currentBalMsg
    CALL PrintString
    MOV AX, balance
    CALL PrintNumber

    CALL WaitKey
    JMP MAIN_MENU

CHANGE_PIN:
    CALL ClearScreen
    LEA DX, changePinMsg
    CALL PrintString

    CALL ReadPINMasked
    CALL ComparePIN

    CMP AL, 1
    JE OLD_PIN_OK
    JMP WRONG_OLD_PIN

OLD_PIN_OK:
    LEA DX, newPinMsg
    CALL PrintString

    CALL ReadPINMasked
    CALL CopyNewPIN

    LEA DX, pinChangedMsg
    CALL PrintString
    CALL WaitKey
    JMP MAIN_MENU

WRONG_OLD_PIN:
    LEA DX, pinErrorMsg
    CALL PrintString
    CALL WaitKey
    JMP MAIN_MENU

EXIT_PROGRAM:
    CALL ClearScreen
    LEA DX, exitMsg
    CALL PrintString

    MOV AH, 4CH
    INT 21H

MAIN ENDP

PrintString PROC
    MOV AH, 09H
    INT 21H
    RET
PrintString ENDP

WaitKey PROC
    LEA DX, pressKey
    CALL PrintString
    MOV AH, 08H
    INT 21H
    RET
WaitKey ENDP

ClearScreen PROC
    MOV AX, 0003H
    INT 10H
    RET
ClearScreen ENDP

ReadPINMasked PROC
    LEA SI, enteredPIN
    MOV CX, 4

READ_PIN_LOOP:
    MOV AH, 08H
    INT 21H

    CMP AL, '0'
    JB READ_PIN_LOOP
    CMP AL, '9'
    JA READ_PIN_LOOP

    MOV [SI], AL
    INC SI

    MOV DL, '*'
    MOV AH, 02H
    INT 21H

    LOOP READ_PIN_LOOP

    RET
ReadPINMasked ENDP

ComparePIN PROC
    LEA SI, enteredPIN
    LEA DI, correctPIN
    MOV CX, 4

COMPARE_LOOP:
    MOV AL, [SI]
    CMP AL, [DI]
    JNE PIN_NOT_MATCH

    INC SI
    INC DI
    LOOP COMPARE_LOOP

    MOV AL, 1
    RET

PIN_NOT_MATCH:
    MOV AL, 0
    RET
ComparePIN ENDP

CopyNewPIN PROC
    LEA SI, enteredPIN
    LEA DI, correctPIN
    MOV CX, 4

COPY_LOOP:
    MOV AL, [SI]
    MOV [DI], AL
    INC SI
    INC DI
    LOOP COPY_LOOP

    RET
CopyNewPIN ENDP

ReadNumber PROC
    XOR BX, BX

READ_NUM_LOOP:
    MOV AH, 01H
    INT 21H

    CMP AL, 13
    JE READ_NUM_DONE

    CMP AL, '0'
    JB READ_NUM_LOOP
    CMP AL, '9'
    JA READ_NUM_LOOP

    SUB AL, '0'
    MOV AH, 0

    PUSH AX

    MOV AX, BX
    MOV CX, 10
    MUL CX
    MOV BX, AX

    POP AX
    ADD BX, AX

    JMP READ_NUM_LOOP

READ_NUM_DONE:
    MOV AX, BX
    RET
ReadNumber ENDP

PrintNumber PROC
    CMP AX, 0
    JNE PRINT_START

    MOV DL, '0'
    MOV AH, 02H
    INT 21H
    RET

PRINT_START:
    XOR CX, CX
    MOV BX, 10

DIVIDE_LOOP:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE DIVIDE_LOOP

PRINT_LOOP:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP PRINT_LOOP

    RET
PrintNumber ENDP

END MAIN