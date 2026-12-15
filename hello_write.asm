; Windows x64 MASM - read a line and echo it to standard output.
GetStdHandle PROTO
ReadFile PROTO
WriteFile PROTO
ExitProcess PROTO

.const
prompt BYTE "Type some text: "

.data?
stdoutHandle QWORD ?
buffer BYTE 256 DUP (?)
bytesRead DWORD ?
bytesWritten DWORD ?

.code
main PROC
    sub rsp, 40                 ; Shadow space and fifth argument

    mov ecx, -11                ; STD_OUTPUT_HANDLE
    call GetStdHandle
    mov stdoutHandle, rax

    mov rcx, rax
    lea rdx, prompt
    mov r8d, SIZEOF prompt
    lea r9, bytesWritten
    mov QWORD PTR [rsp+32], 0
    call WriteFile
    test eax, eax
    jz failed

    mov ecx, -10                ; STD_INPUT_HANDLE
    call GetStdHandle

    mov rcx, rax                ; Input handle
    lea rdx, buffer
    mov r8d, SIZEOF buffer      ; Maximum bytes to read
    lea r9, bytesRead
    mov QWORD PTR [rsp+32], 0   ; Synchronous I/O
    call ReadFile
    test eax, eax
    jz failed

    mov rcx, stdoutHandle
    lea rdx, buffer
    mov r8d, bytesRead          ; Echo only the bytes received
    lea r9, bytesWritten
    mov QWORD PTR [rsp+32], 0
    call WriteFile
    test eax, eax
    jz failed

    xor ecx, ecx                ; Success
    call ExitProcess

failed:
    mov ecx, 1
    call ExitProcess
main ENDP
END
