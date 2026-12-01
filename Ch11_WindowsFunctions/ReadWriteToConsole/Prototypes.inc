;MS-WINDOWS FUNCTION PROTOTYPES
ExitProcess proto,						;ExitProcess is a built-in windows procedure
	dwExitCode:dword		
GetStdHandle proto,					;GetStdHandle is a built-in windows procedure
	nStdHandle:handle
WriteConsole proto,						;WriteConsole is a built-in windows procedure
	nStdHandle: handle,					;handle is returned from GetStdHandle
	lpStringToWrite: ptr byte,		;offset of String to write to the console
	nBytesToWrite: dword,			;max number of bytes to write to console
	lpBytesWritten: ptr word,		;number of bytes written to console
	lpReserved:dword						;reserved - null

;USER-DEFINED FUNCTION PROTOTYPES
WriteString proto,
	addrString:ptr byte,
	lenString:dword
WriteInt proto,
	num:dword
convertNumToStr proto, 
	num:dword