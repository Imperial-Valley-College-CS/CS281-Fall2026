.386
.model flat, stdcall
.stack 4096

ExitProcess proto, dwExitCode:dword
compareTo proto, addrStr1:ptr dword, addrStr2:ptr dword

.data
	str1 byte "jones",0
	str2 byte "jonesy", 0
	ans dword 0

.code
	main proc
		
		;push offset str1
		;push offset str2
		;call compareTo

		invoke compareTo, addr str1, addr str2
		mov ans, eax

		INVOKE ExitProcess, 0
	main endp

	compareTo proc, addrStr1:ptr dword, addrStr2:ptr dword
		mov esi, addrStr1		;move offset of str1 into ESI
		mov edi, addrStr2	;move offset of str2 into EDI

		cld							;clear direction flag such that ESI and EDI are incremented by 1
		L1:
			cmp byte ptr [esi], 0
			je reachedEndStr1
			cmp byte ptr [edi], 0
			je reachedEndStr2
			cmpsb						;no operands needed (compares single byte in ESI to single byte in EDI)
			jne subtractChars	;found distinct characters
			jmp L1


		subtractChars:
			movzx eax, byte ptr [esi-1]		;move character from str1 into EAX
			movzx ebx, byte ptr [edi-1]		;move character from str2 into EBX
			sub eax, ebx							;subtract character from str1 - str2
			ret

		reachedEndStr1:
			mov eax, 0
				L2:
					dec eax
					inc edi
					cmp byte ptr [edi], 0		;reached end of str2
					je done
					jmp L2

			reachedEndStr2:
			mov eax, 0
				L3:
					inc eax
					inc esi
					cmp byte ptr [esi], 0		;reached end of str1
					je done
					jmp L3

			done:
				ret
			
	compareTo endp
END main