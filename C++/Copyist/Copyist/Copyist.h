#include "stdsfx.h"
#include "windows.h"
#include "resource.h"

// Используемые функции
void __stdcall WndMain();
LRESULT CALLBACK WinProc(HWND, UINT, WPARAM, LPARAM);

// Предопределённые переменные
TCHAR			_ClassName[]	= TEXT("HTML Copyist");
WNDCLASSEX		_wcex			= {sizeof(WNDCLASSEX), CS_PARENTDC, WinProc, 0, 0, 0, 0, 0,
									(HBRUSH)COLOR_WINDOW, 0, (LPCTSTR)_ClassName, 0};