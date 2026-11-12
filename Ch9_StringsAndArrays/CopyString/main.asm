.386
.model flat, stdcall
.stack 4096

ExitProcess proto, dwExitCode:dword

.data
	someWord byte "california",0
	lenWord = ($-someWord)-1
	cpWord byte lenWord dup(?), 0

.code
	main proc

		push offset someWord
		push offset cpWord
		push lenWord
		call copyString
		
		INVOKE ExitProcess, 0
	main endp

	copyString proc
		push ebp				;save ebp
		mov ebp, esp			;create base-stack pointer
		push esi
		push edi
		push ecx
		mov esi, [ebp+16]		;move offset of someWord into ESI
		mov edi, [ebp+12]		;move offset of cpWord into EDI
		mov ecx, [ebp+8]		;move lenWord into ECX

		cld					;clear direction flag such that ESI & EDI are incremented by MOVSB
		rep movsb

		done:
			pop ecx
			pop edi
			pop esi
			pop ebp
			ret 12
	copyString endp

END main