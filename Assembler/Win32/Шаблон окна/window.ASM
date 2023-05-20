format PE GUI 4.0
entry  WinMain

include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\ENCODING\WIN1251.INC'
include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\win32w.inc'

section 'MAIN' code readable writeable executable

;================================ДАННЫЕ=======================================;

WC	WNDCLASS  0,WindowProc,0,0,0,0,0,COLOR_WINDOW,0,ClassName

msg	MSG

WindowName	CHAR	'Шаблонное окно'
ClassName	db	'window',0

;=================================КОД=========================================;

;--------------------------Главная процедура----------------------------------;
   WinMain:

	; Получим идентификатор приложения
	invoke	 GetModuleHandle,0
	mov	 [WC.hInstance],eax

	; Зарегистрируем оконный класс
	invoke	 RegisterClass,WC

	; Создадим окно
	invoke	   CreateWindowEx,0,ClassName,WindowName, \
		   WS_VISIBLE+WS_OVERLAPPEDWINDOW,CW_USEDEFAULT, \
		   CW_USEDEFAULT,333,333,0,0,[WC.hInstance],0

	; Сохраним идентификатор окна
	mov	   edx,eax

	; Цикл обработки сообщений
  MessageLoop:

	; Получим следующее сообщение из очереди
	invoke	GetMessage,msg,edx,0,0
	test	eax,eax 	     ; Если программу пытаются закрыть
	jne	NotClose

	   ; Выходим из приложения
	   ret

   NotClose: ; Продолжаем работу

	; Отошлём сообщение оконной процедуре
	invoke	DispatchMessage,msg

	jmp	MessageLoop	; Начнём с начала
;-----------------------------------------------------------------------------;

;------------------------Оконная процедура------------------------------------;
   proc WindowProc hWnd,uMsg,wParam,lParam
   ; процедура не должна изменять регистры EBP,EDI,ESI и EBX !

	mov	eax,[uMsg] ; скопируем из памяти в регистр для оптимизации

	cmp	eax,WM_DESTROY	 ; Если хотят закрыть программу
	jne	NClose

	   ; Закроем программу
	   invoke    PostQuitMessage,[wParam]

   NClose:  ; Если закрыть нас не хотят

	invoke	DefWindowProc,[hWnd],[uMsg],[wParam],[lParam]

	ret
   endp
;-----------------------------------------------------------------------------;

;===========================Таблица импорта===================================;
section 'import' import data readable writeable

   library kernel32,'KERNEL32.DLL',\
	  user32,'USER32.DLL'

   include  'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\APIW\KERNEL32.INC'
   include  'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\APIW\USER32.INC'
;=============================================================================;

section 'reloc' data discardable fixups