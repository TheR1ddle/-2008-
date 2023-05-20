#include "Copyist.h"
#include "windows.h"
#include "WinUser.h"

LRESULT CALLBACK WinProc(HWND hWnd, UINT uMsg, WPARAM wParam, LPARAM lParam)
{
	switch(uMsg)
	{
		case WM_DESTROY:
			PostQuitMessage((int)wParam);
			break;
		case WM_CREATE:
			// Создание кнопок
			CreateWindowEx(0, _ClassButton, TEXT("Обзор"), WS_CHILD|BS_PUSHBUTTON|BS_MULTILINE|BS_CENTER|BS_VCENTER,

			break;
		default:
			return DefWindowProc(hWnd, uMsg, wParam, lParam);
	}
	return 0;
}

void __stdcall WndMain()
{
	MSG		msg;
	MSG*	lpmsg = &msg;

	_wcex.hInstance	= GetModuleHandle(NULL);
	_wcex.hIcon		= _wcex.hIconSm = LoadIcon(_wcex.hInstance,(LPCTSTR)IDI_MAIN);
	_wcex.hCursor	= LoadCursor(_wcex.hInstance,(LPCTSTR)IDC_CURSOR);
	RegisterClassEx(&_wcex);

	CreateWindowEx(WS_EX_CONTROLPARENT|WS_EX_LAYERED, _ClassName, _ClassName,
		WS_VISIBLE|WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT, 504, 304, NULL, NULL,
		_wcex.hInstance, NULL);

	while(GetMessage(lpmsg, 0, 0, 0))
	{
		TranslateMessage(lpmsg);
		DispatchMessage(lpmsg);
	}
	return;
}