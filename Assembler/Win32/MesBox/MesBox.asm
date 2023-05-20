.386
.model flat, stdcall 

includelib	import32.lib

extrn	MessageBoxA:PROC
extrn	ExitProcess:PROC

.data
mesbox_text	db 'Я учусь программировать в Windows!',0
mesbox_title	db 'Заголовок окошка MessageBox',0

.code
start:
	; Загрузка в стек параметров (задом на перёд), как в C/C++:
	push	0 ; Стиль окна (UINT uType) - по умолчанию
	push	offset mesbox_title ; адрес заголовка окна (LPCTSTR lpCaption)
	push	offset mesbox_text  ; адрес выводимого текста (LPCTSTR lpText)
	push	0 ; HWND hWnd=0 - владельца нашего окна НЕТ
	; Вызов функции MessageBox
	call	MessageBoxA
	push	0 ; Завершающий код для всех потоков (UINT uExitCode)
	call	ExitProcess
ends
end	start