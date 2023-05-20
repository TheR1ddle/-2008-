;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Программа идентификации процессора.                                                        ;
;               Автор: Казаков Н. Ю.                                                               ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  format PE GUI 4.0
  entry WinMain

  include 'WIN32WXP.INC'
  include 'ENCODING\WIN1251.INC'

	IDI_ICON	equ	2
	IDC_CURSOR	equ	4

section '.K@Z@K' code readable writeable

  mbp		MSGBOXPARAMS	sizeof.MSGBOXPARAMS,0,0,0,Caption,MB_USERICON+MB_OK,IDI_ICON,0,0,\
				LANG_RUSSIAN

  position	dd		0	; текущая байтовая позиция в буфере с текстом

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Процедура копирования указанной строки в буфер                                             ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc StringCopy stdcall uses eax ebx edx esi edi,\
  pString:DWORD
	mov	edi,[mbp.lpszText]
	mov	esi,[pString]	; в ESI адрес считываемого символа
	add	edi,[position]	; в EDI адрес записываемого символа
	xor	ecx,ecx 	; в ECX смещение
	mov	eax,ecx
      @@:
	mov	ax,[esi+ecx]
	test	eax,eax
	je	@F
	mov	[edi],ax
	inc	ecx
	inc	ecx
	inc	edi
	inc	edi
	jmp	@B
      @@:
	add	[position],ecx
	; Копирование завершено, выход из процедуры
	ret
endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Главная процедура программы                                                                ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
proc WinMain stdcall
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Инициализация программы                                                                    ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	mov	[position],0
	invoke	GetModuleHandle,0
	mov	[mbp.hInstance],eax
	; Выделение памяти для текста
	invoke	VirtualAlloc,0,315,MEM_COMMIT+MEM_RESERVE,PAGE_READWRITE
	mov	[mbp.lpszText],eax
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Тестирование процессора и формирование текста                                              ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	stdcall StringCopy,FamilyText
	stdcall StringCopy,NewString
	; Копирование регистра флагов в EAX
	pushfd
	pop	eax
	; Проверка поддержки процессором команды CPUID
	bt	eax,21
	jae	@F	; если команда поддерживается
	stdcall StringCopy,FText1
	stdcall StringCopy,NewString
	; Определение семейства процессора
      @@:
	xor	eax,eax
	cpuid
	cmp	eax,1h
	jne	@F
	stdcall StringCopy,FText2
	jmp	.type
      @@:
	cmp	eax,2h
	jne	 @F
	stdcall StringCopy,FText3
	jmp	.type
      @@:
	cmp	eax,3h
	jne	@F
	stdcall StringCopy,FText4
	jmp	.type
      @@:
	cmp	eax,80000008h
	jne	@F
	stdcall StringCopy,FText8
	stdcall StringCopy,_Or
	stdcall StringCopy,FText9
	stdcall StringCopy,_Or
	stdcall StringCopy,FText10
	jmp	.type
      @@:
	cmp	eax,80000004h
	jne	@F
	stdcall StringCopy,FText567
	jmp	.type
      @@:
	stdcall StringCopy,FText14
	stdcall StringCopy,FText13
	; Определение типа процессора
  .type:
	stdcall StringCopy,NewString
	stdcall StringCopy,NewString
	stdcall StringCopy,TypeText
	stdcall StringCopy,NewString
	xor	eax,eax
	inc	eax
	cpuid
	cmp	eax,00101000b shl 4
	jne	@F
	stdcall StringCopy,TText1
	jmp	.type2
      @@:
	cmp	eax,00100100b shl 4
	jne	@F
	stdcall StringCopy,TText2
	jmp	.type2
      @@:
	cmp	eax,10100100b shl 4
	jne	@F
	stdcall StringCopy,TText3
	jmp	.type2
      @@:
	cmp	eax,10100010b shl 4
	jne	@F
	stdcall StringCopy,TText5
	jmp	.type2
      @@:
	cmp	eax,01101000b shl 4
	jne	@F
	stdcall StringCopy,TText6
	jmp	.type2
      @@:
	cmp	eax,01101100b shl 4
	jne	@F
	stdcall StringCopy,TText7
	jmp	.type2
      @@:
	cmp	eax,01101010b shl 4
	jne	@F
	stdcall StringCopy,TText8
	jmp	.type2
      @@:
	cmp	eax,01100110b shl 4
	jne	@F
	stdcall StringCopy,TText9
	jmp	.type2
      @@:
	cmp	eax,01101110b shl 4
	jne	@F
	stdcall StringCopy,TText10
	jmp	.type2
      @@:
	cmp	eax,01101100b shl 4
	jne	@F
	stdcall StringCopy,TText11
	jmp	.type2
      @@:
	cmp	eax,11110000b shl 4
	jne	@F
	stdcall StringCopy,TText12
      @@:
	stdcall StringCopy,FText14
	stdcall StringCopy,TText12
	; Определение типа процессоора по мощности
  .type2:
	stdcall StringCopy,NewString
	test	eax,00b shl 12
	jne	@F
	stdcall StringCopy,TText13
	jmp	.support
      @@:
	test	eax,10b shl 12
	jne	@F
	stdcall StringCopy,TText14
	jmp	.support
      @@:
	test	eax,01b shl 12
	jne	@F
	stdcall StringCopy,TText15
	jmp	.support
      @@:
	stdcall StringCopy,TText16
	; Определение поддерживаемых команд
  .support:
	stdcall StringCopy,NewString
	stdcall StringCopy,NewString
	stdcall StringCopy,SupportText
	stdcall StringCopy,NewString
	bt	edx,23
	jae	@F
	stdcall StringCopy,SText
	stdcall StringCopy,SText1
	stdcall StringCopy,NewString
	jmp	.exit
      @@:
	bt	edx,25
	jae	@F
	stdcall StringCopy,SText
	stdcall StringCopy,SText2
	stdcall StringCopy,SText3
	stdcall StringCopy,NewString
	jmp	.exit
      @@:
	bt	edx,26
	jae	@F
	stdcall StringCopy,SText
	stdcall StringCopy,SText2
	stdcall StringCopy,SText4
	stdcall StringCopy,NewString
	jmp	.exit
      @@:
	bt	ecx,0
	jae	@F
	stdcall StringCopy,SText
	stdcall StringCopy,SText2
	stdcall StringCopy,SText5
	stdcall StringCopy,NewString
	jmp	.exit
      @@:
	bt	edx,0
	jae	@F
	stdcall StringCopy,SText
	stdcall StringCopy,SText6
	stdcall StringCopy,NewString
	jmp	.exit
      @@:
	stdcall StringCopy,SText0
	mov	eax,[position]
	inc	eax
	inc	eax
	add	eax,[mbp.lpszText]
	mov	[eax],word 0
	; Проверка завершена
  .exit:
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;       Завершение программы                                                                       ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	; Вывод текста
	invoke	MessageBoxIndirect,mbp
	; Освобождение памяти
	invoke	VirtualFree,[mbp.lpszText],0,MEM_RELEASE
	; Выход из приложения
	ret
endp

  Caption	TCHAR	" C P U i d",0
  FamilyText	TCHAR	"Семейство процессора:",0
  FText1	TCHAR	"Ранняя версия до i486 включительно",0
  FText2	TCHAR	"Поздняя версия i486 или процессор Pentium",0
  FText3	TCHAR	"Pentium Pro/II или Intel Celeron",0
  FText4	TCHAR	"Pentium III",0
  FText567	TCHAR	"Pentium 4 или Intel Xeon или Pentium M",0
  FText8	TCHAR	"Pentium 4 с поддержкой Hyper Threading",0
  FText9	TCHAR	"Pentium D Processor (8xx)",0
  FText10	TCHAR	"Pentium D Processor (9xx)",0
  FText11	TCHAR	"Intel Core Duo",0
  FText12	TCHAR	"Intel Core 2 Duo",0
  FText13	TCHAR	"Intel Xeon Processor 3000,3200,5100,5300 Series",0
  FText14	TCHAR	"Лучше ",0
  TypeText	TCHAR	"Тип процессора:",0
  TText1	TCHAR	"i486DX",0
  TText2	TCHAR	"i486SX",0
  TText3	TCHAR	"Pentium 75-200",0
  TText5	TCHAR	"Pentium MMX 166-200",0
  TText6	TCHAR	"Pentium Pro",0
  TText7	TCHAR	"Pentium II, модель 3",0
  TText8	TCHAR	"Pentium II, модель 5 Xeon",0
  TText9	TCHAR	"Celeron, модель 6",0
  TText10	TCHAR	"Pentium III и Pentium III Xeon",0
  TText11	TCHAR	"Pentium II Overdrive",0
  TText12	TCHAR	"Pentium 4",0
  TText13	TCHAR	"обычный (OEM)",0
  TText14	TCHAR	"разогнанный (Overdrive)",0
  TText15	TCHAR	"двухпроцессорная модель (dual)",0
  TText16	TCHAR	"неизвесно",0
  SupportText	TCHAR	"Поддерживает:",0
  SText1	TCHAR	"MMX/3DNow-расширения",0
  SText2	TCHAR	"XMM-расширения",0
  SText3	TCHAR	" SSE",0
  SText4	TCHAR	" SSE2",0
  SText5	TCHAR	" SSE3",0
  SText6	TCHAR	"сопроцессора",0
  SText 	TCHAR	"команды ",0
  SText0	TCHAR	"ничего",0
  NewString	TCHAR	000Dh,000Ah,0
  _Or		TCHAR	000Dh,000Ah," или ",000Dh,000Ah,0

section '.import' import data readable writeable
  library kernel32,'KERNEL32.DLL',\
	user32,'USER32.DLL',\
	gdi32,'GDI32.DLL',\
	advapi32,'ADVAPI32.DLL',\
	comctl32,'COMCTL32.DLL',\
	comdlg32,'COMDLG32.DLL',\
	shell32,'SHELL32.DLL',\
	wsock32,'WSOCK32.DLL'

  include 'API\KERNEL32.INC'
  include 'API\USER32.INC'
  include 'API\GDI32.INC'
  include 'API\ADVAPI32.INC'
  include 'API\COMCTL32.INC'
  include 'API\COMDLG32.INC'
  include 'API\SHELL32.INC'
  include 'API\WSOCK32.INC'

section '.rsrc' resource data readable

  directory RT_ICON,icons,\
	    RT_GROUP_ICON,group_icons,\
	    RT_VERSION,versions

  resource icons,\
	1,LANG_NEUTRAL,icon_data

  resource group_icons,\
	IDI_ICON,LANG_NEUTRAL,main_icon

  resource versions,\
	5,LANG_RUSSIAN+SUBLANG_DEFAULT,version

  icon main_icon,icon_data,'cpuid.ico'

  versioninfo version,VOS__WINDOWS32,VFT_APP,VFT2_UNKNOWN,LANG_RUSSIAN+SUBLANG_DEFAULT,0,\
	'FileDescription','Идентификатор процессора',\
	'LegalCopyright','No rights reserved.',\
	'FileVersion','1.0',\
	'ProductVersion','1.0',\
	'OriginalFilename','CPUID.EXE'