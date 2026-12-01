.386
.model flat, stdcall
.stack 4096

include Constants.inc
include Prototypes.inc

.data
	bytesWritten dword ?
	numAsString byte 5 dup(0)
	myName byte "Octavio Ortiz", 0
	lenStr = ($-myName)
	myAge dword 581 

.code
	main proc
		
		invoke WriteString, addr myName, lenStr
		invoke WriteInt, myAge
		INVOKE ExitProcess, 0

	main endp

WriteInt proc, num:dword
	invoke convertNumToStr, num
	invoke WriteString, addr numAsString, 3
	ret
WriteInt endp

convertNumToStr proc, num:dword
	
	mov eax, num			;move number into eax (for division purposes)
	mov bl, 10					;move divisor (10) into BL
	mov esi, offset numAsString

	L1:
		cmp eax, 0			;check if number has been reduced down to zero
		je done
		div bl					;divides number in AX by number in BL (AH-rem, AL-quotient)
		movzx edx, ah		;move remainder into EDX
		add edx, 30h		;converts number into a character equivalent
		mov [esi], dl			;move into memory
		inc esi					;move to next byte in memory for next iteration
		movzx eax, al		;moves quotient into eax for next iteration
		jmp L1

		done:
			ret
convertNumToStr endp

WriteString proc, addrString: ptr byte, lenString:dword
	
	;invoke GetStdHandle to get a handle to standard out (console) - handle is returned in EAX
	invoke GetStdHandle, STD_OUTPUT_HANDLE
	;invoke WriteConsole to write a string to our console
	invoke WriteConsole, eax, addrString, lenString, bytesWritten, 0

	ret
WriteString endp

END main