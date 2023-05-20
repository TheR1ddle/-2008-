/*
		Программа идентификации процессора.
	Автор: Казаков Н.Ю.
*/

#include <windows.h>
#include "resource.h"

LRESULT CALLBACK __stdcall WndProc(HWND hWnd, UINT uMsg, WPARAM wParam, LPARAM lParam);
void CPUid (void);

struct _regs	{
	unsigned int _EAX;
	unsigned int _EBX;
	unsigned int _ECX;
	unsigned int _EDX;
};
#define BufSize 256
struct _Buffer	{
	_regs regs;
	wchar_t Buf[BufSize];
};
_Buffer *Buffer;

wchar_t ClassName[] = L"CPUid";
wchar_t WindowName[] = L" C P U i d";
wchar_t Button[] = L"BUTTON";
wchar_t SaveButton[] = L"Сохранить";
wchar_t ExitButton[] = L"Выход";
wchar_t AboutButton[] = L"О программе";

// Из следующих строк формируется результирующий текст
wchar_t Family[][42] =	{	
	{L"Семейство процессора:"},
	{L"Ранняя версия до i486 включительно"},
	{L"Поздняя версия i486 или процессор Pentium"},
	{L"Pentium Pro/II или Intel Celeron"},
	{L"Pentium III"},
	{L"Pentium 4"},
	{L"Intel Xeon"},
	{L"Pentium M"},
	{L"Pentium 4 с поддержкой Hyper Threading"},
	{L"После Pentium 4 Hyper Threading"}	};
wchar_t Type[][31] =	{
	{L"Тип процессора:"},
	{L"i486DX"},
	{L"i486SX"},
	{L"Pentium 75-200"},
	{L"Pentium MMX 166-200"},
	{L"Pentium Pro"},
	{L"Pentium II, модель 3"},
	{L"Pentium II, модель 5 Xeon"},
	{L"Celeron, модель 6"},
	{L"Pentium III и Pentium III Xeon"},
	{L"Pentium II Overdrive"},
	{L"Pentium 4"},
	{L"обычный (OEM)"},
	{L"разогнанный (Overdrive)"},
	{L"двухпроцессорная модель (dual)"},
	{L" а Х-- его знает"}	};
wchar_t Support[][21] =	{
	{L"Поддерживает:"},
	{L"MMX-расширения"},
	{L"XMM-расширения"},
	{L"SSE"},
	{L"SSE2"},
	{L"SSE3"},
	{L"команды сопроцессора"},
	{L"ОС поддерживает:"}	};

WNDCLASSEX wc = {sizeof WNDCLASSEX,CS_BYTEALIGNCLIENT | CS_BYTEALIGNWINDOW | CS_SAVEBITS,&WndProc,
0,0,0,0,0,(HBRUSH)COLOR_WINDOW,0,ClassName,0};

LOGFONT lf = {17,0,0,0,FW_LIGHT,FALSE,FALSE,FALSE,ANSI_CHARSET,OUT_DEFAULT_PRECIS,
CLIP_DEFAULT_PRECIS,DRAFT_QUALITY,FIXED_PITCH | FF_DONTCARE,L"Lucida Sans Unicode"};

HWND hMainWindow, hSaveButton, hExitButton, hAboutButton, hEdit, Focus;
HFONT hFont;

WPARAM WndMain()
{
	MSG	msg;
	// Регистрация оконного класса
	wc.hInstance = GetModuleHandle(NULL);
	wc.hIcon = wc.hIconSm = LoadIcon(wc.hInstance,(LPCWSTR)IDI_ICON1);
	wc.hCursor = LoadCursor(wc.hInstance,(LPCWSTR)IDC_POINTER);
	RegisterClassEx(&wc);
	// Создание шрифта
	hFont = CreateFontIndirect(&lf);
	// Выделение блока виртуальной памяти
	Buffer = (_Buffer*)VirtualAlloc(NULL,BufSize,MEM_RESERVE | MEM_COMMIT,PAGE_READWRITE);
	// Создание всех окон программы
	hMainWindow = CreateWindowEx(0,ClassName,WindowName,WS_CAPTION | WS_SYSMENU | WS_VISIBLE | WS_GROUP,
		((GetSystemMetrics(SM_CXVIRTUALSCREEN)/2)-(777/2)),((GetSystemMetrics(SM_CYVIRTUALSCREEN)/2)-(467/2)),777,467,
		NULL,NULL,wc.hInstance,NULL);
	hSaveButton = CreateWindowEx(0,Button,SaveButton,BS_PUSHBUTTON | BS_CENTER | BS_MULTILINE |
		BS_TEXT | BS_VCENTER | WS_CHILD | WS_GROUP | WS_VISIBLE,0,420,256,22,hMainWindow,HMENU(1),
		wc.hInstance,NULL);
	hExitButton = CreateWindowEx(0,Button,ExitButton,BS_DEFPUSHBUTTON | BS_CENTER | BS_MULTILINE |
		BS_TEXT | BS_VCENTER | WS_CHILD | WS_GROUP | WS_TABSTOP | WS_VISIBLE,257,420,256,22,
		hMainWindow,HMENU(2),wc.hInstance,NULL);
	hAboutButton = CreateWindowEx(0,Button,AboutButton,BS_PUSHBUTTON | BS_CENTER | BS_MULTILINE |
		BS_TEXT | BS_VCENTER | WS_CHILD | WS_GROUP | WS_VISIBLE,515,420,256,22,hMainWindow,HMENU(3),
		wc.hInstance,NULL);
	hEdit = CreateWindowEx(NULL,L"EDIT",NULL,ES_LEFT | ES_MULTILINE | ES_NOHIDESEL | ES_READONLY | WS_VISIBLE |
		WS_CHILD,0,0,777,420,hMainWindow,NULL,wc.hInstance,NULL);
	// Установка шрифта в дочерних окнах
	SendMessage(hSaveButton,WM_SETFONT,WPARAM(hFont),MAKELPARAM(TRUE,0));
	SendMessage(hExitButton,WM_SETFONT,WPARAM(hFont),MAKELPARAM(TRUE,0));
	SendMessage(hAboutButton,WM_SETFONT,WPARAM(hFont),MAKELPARAM(TRUE,0));
	SendMessage(hEdit,WM_SETFONT,WPARAM(hFont),MAKELPARAM(TRUE,0));
	// Регистрация горячих клавиш
	RegisterHotKey(hMainWindow,0xAAAA,UINT(NULL),VK_TAB);
	RegisterHotKey(hMainWindow,0xBBAA,UINT(NULL),VK_LEFT);
	RegisterHotKey(hMainWindow,0xBBBA,UINT(NULL),VK_RIGHT);
	RegisterHotKey(hMainWindow,0xBBBB,UINT(NULL),0x000D);	// клавиша ENTER
	RegisterHotKey(hMainWindow,0xBBBC,UINT(NULL),VK_UP);
	RegisterHotKey(hMainWindow,0xBBCC,UINT(NULL),VK_DOWN);
	// Установка курсора для дочерних окон
	SetClassLong(hSaveButton,GCL_HCURSOR,LONG(wc.hCursor));
	SetClassLong(hExitButton,GCL_HCURSOR,LONG(wc.hCursor));
	SetClassLong(hAboutButton,GCL_HCURSOR,LONG(wc.hCursor));
	SetClassLong(hEdit,GCL_HCURSOR,LONG(wc.hCursor));
	// Установка фокуса на кнопку "Выход"
	SetFocus(hExitButton);
	// Идентификация процессора
	CPUid();
	// Вывод текста в EDIT
	SendMessage(hEdit,WM_SETTEXT,0,LPARAM(Buffer));
	// Цикл обработки сообщений
	while (GetMessage(&msg,HWND(NULL),0,0))
	{
		TranslateMessage(&msg);
		DispatchMessage(&msg);
	}
	DeleteObject(hFont);	// удаление шрифта
	VirtualFree(Buffer,NULL,MEM_RELEASE);	// освобождение выделенной памяти
	return msg.wParam;
}

// Оконная процедура
LRESULT CALLBACK __stdcall WndProc(HWND hWnd, UINT uMsg, WPARAM wParam, LPARAM lParam)
{
	HWND focus = GetFocus();
	if (((focus != hExitButton) && (focus != hAboutButton) && (focus != hSaveButton)) || focus == hEdit)
		SetFocus(Focus);
	switch(uMsg)	{
		case WM_LBUTTONDOWN:
			SetFocus(Focus);
			ShowWindow(Focus,SW_SHOW);
			break;
		case WM_COMMAND:
			switch(LOWORD(wParam))	{
				case 1:
					// Save;
					break;
				case 2:
					DestroyWindow(hMainWindow);
					break;
				case 3:
					MessageBox(hMainWindow,
						LPCWSTR(L"Программа предназначена для определения\n основных характеристик процессора.\n\
		Автор: Казаков Н. Ю."),LPCWSTR(L"О программе CPUid"),MB_OK | MB_ICONASTERISK);
					break;	}
			break;
		case WM_NCMOUSEMOVE:
			switch (wParam)
			{	case HTCAPTION:
				case HTCLOSE:
				case HTMAXBUTTON:
				case HTMINBUTTON:
				case HTSYSMENU:
					SetCursor(wc.hCursor);
					break;	}
			break;
		case WM_HOTKEY:	// управление фокусом кнопок с помощью горячих клавиш
			switch (UINT(HIWORD(lParam))){
				case 0x000D:
					SendMessage(focus,BM_CLICK,0,0);
					break;
				case VK_TAB:
				case VK_DOWN:
				case VK_RIGHT:
					if (focus == hAboutButton)	{
						SetFocus(hSaveButton);
						Focus = hSaveButton;	}
					else if (focus == hSaveButton)	{
						SetFocus(hExitButton);
						Focus = hExitButton;		}
					else if (focus == hExitButton)	{
						SetFocus(hAboutButton);
						Focus = hAboutButton;		}
					break;	
				case VK_LEFT:
				case VK_UP:
					if (focus == hSaveButton)	{
						SetFocus(hAboutButton);
						Focus = hAboutButton;	}
					else if (focus == hAboutButton)	{
						SetFocus(hExitButton);
						Focus = hExitButton;		}
					else if (focus == hExitButton)	{
						SetFocus(hSaveButton);
						Focus = hSaveButton;		}
					break;				 }
			break;
		case WM_DESTROY:
			PostQuitMessage(int(wParam));
			break;
		default: return DefWindowProc(hWnd,uMsg,wParam,lParam);	}
	return 0;
}

// Процедура использования команды процессора CPUid
void ID(unsigned int x)
{	
	unsigned int __EAX,__EBX,__ECX,__EDX;
	__asm
	{
	mov	eax,x
	cpuid
	mov	__EAX,eax
	mov	__EBX,ebx
	mov	__ECX,ecx
	mov	__EDX,edx
	}
	Buffer->regs._EAX = __EAX;
	Buffer->regs._EBX = __EBX;
	Buffer->regs._ECX = __ECX;
	Buffer->regs._EDX = __EDX;
	return;
}

//		Процедура идентификации процессора.
// На основе данных о процессоре генерирует форматированный текст в Buffer`е
void CPUid (void)
{	
	wchar_t BrandUNICODE[96];
	char BrandASCII[96];
	unsigned int w, __EAX;
	
	__asm	{
		pushfd
		pop	__EAX
	}
	Buffer->regs._EAX = __EAX;
	unsigned int i = 0;
	if (!(Buffer->regs._EAX & 0x00200000))
	{
		for (; Family[0][i]; ++i) Buffer->Buf[i] = Family[0][i];
		Buffer->Buf[++i] = 0x000D;
		Buffer->Buf[++i] = 0x000A;
		for (unsigned int j = 0; Family[1][j]; ++j, ++i) {Buffer->Buf[i] = Family[1][j];};
		return;
	}
	ID(0);
	// Вывод строки идентификатора процессора
	Buffer->Buf[++i] = LOWORD(Buffer->regs._EBX);
	Buffer->Buf[++i] = HIWORD(Buffer->regs._EBX);
	Buffer->Buf[++i] = LOWORD(Buffer->regs._ECX);
	Buffer->Buf[++i] = HIWORD(Buffer->regs._ECX);
	Buffer->Buf[++i] = LOWORD(Buffer->regs._EDX);
	Buffer->Buf[++i] = HIWORD(Buffer->regs._EDX);
	Buffer->Buf[++i] = 0x000D;
	Buffer->Buf[++i] = 0x000A;
	// Семейство прооцессора
	for (unsigned int j = 0; Family[0][j]; ++i, ++j) {Buffer->Buf[i] = Family[0][j];};
	Buffer->Buf[++i] = 0x000D;
	Buffer->Buf[++i] = 0x000A;
	switch (Buffer->regs._EAX)
	{
		case 1:
			w = 2;
			break;
		case 2:
			w = 3;
			break;
		case 3:
			w = 4;
			break;
		case 0x80000004:
			w = 5;
			break;
		case 0x80000008:
			w = 8;
			break;
		default:
			w = 9;
	}
	Buffer->Buf[++i] = 0x000D;
	Buffer->Buf[++i] = 0x000A;
	// Тип
	for (unsigned int j = 0; Type[0][j]; ++i, ++j) {Buffer->Buf[i] = Family[0][j];};
	Buffer->Buf[++i] = 0x000D;
	Buffer->Buf[++i] = 0x000A;
	ID(1);
	return;
}