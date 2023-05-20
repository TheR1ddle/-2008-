// Программа для эксперементов с графикой и графическим контекстом устройства
//

#include "stdafx.h"

// Глобальные переменные
TCHAR szWindowClass[] = TEXT("DC0");
HWND MyWindow;
HDC hDC;
int CX,CY;
COLORREF c;

LRESULT CALLBACK	WndProc(HWND, UINT, WPARAM, LPARAM);	// процедура окна
void CALLBACK TimerProc(HWND, UINT, UINT_PTR, DWORD);	// процедура таймера

int APIENTRY _tWinMain(HINSTANCE hInstance,
                     HINSTANCE hPrevInstance,
                     LPTSTR    lpCmdLine,
                     int       nCmdShow)
{
 	// Локальные переменные
	MSG msg;
	WNDCLASSEX wcex;

	wcex.cbSize = sizeof(WNDCLASSEX);

	wcex.style			= CS_BYTEALIGNCLIENT | CS_BYTEALIGNWINDOW | CS_OWNDC | CS_PARENTDC;
	wcex.lpfnWndProc	= WndProc;
	wcex.cbClsExtra		= 0;
	wcex.cbWndExtra		= 0;
	wcex.hInstance		= hInstance;
	wcex.hIcon			= NULL;
	wcex.hCursor		= NULL;
	wcex.hbrBackground	= (HBRUSH)(COLOR_WINDOW);
	wcex.lpszMenuName	= NULL;
	wcex.lpszClassName	= (LPCWSTR)szWindowClass;
	wcex.hIconSm		= NULL;

	RegisterClassEx(&wcex);

	CX = GetSystemMetrics(SM_CXSCREEN);
	CY = GetSystemMetrics(SM_CYSCREEN);

	MyWindow = CreateWindowEx(0,(LPCWSTR)szWindowClass,NULL,WS_CLIPCHILDREN | WS_CLIPSIBLINGS | WS_VISIBLE |
		WS_MAXIMIZE | WS_SYSMENU | WS_MAXIMIZEBOX | WS_MINIMIZEBOX,0,0,
		CX,CY,NULL,NULL,wcex.hInstance,NULL);

	// Цикл обработки сообщений
	while (GetMessage(&msg, NULL, 0, 0))
	{
		TranslateMessage(&msg);
		DispatchMessage(&msg);
	}

	return (int) msg.wParam;
}

LRESULT CALLBACK WndProc(HWND hWnd, UINT message, WPARAM wParam, LPARAM lParam)
{
	switch (message)
	{
	case WM_ACTIVATE:
		if (LOWORD(wParam) == WA_ACTIVE)
		{
			// получим контекст устройства окна
			hDC = GetWindowDC(MyWindow);
			// Копирование изображения контекста в памяти hCDC на контекст устройства hDC
			// Установка первоначальной позиции для рисования
			MoveToEx(hDC,CX/2,CY/2,NULL);
			SetTimer(hWnd,1,20,(TIMERPROC)TimerProc);
		}
		break;
	case WM_DESTROY:
		KillTimer(hWnd,1);
		PostQuitMessage(0);
		break;
	default:
		return DefWindowProc(hWnd, message, wParam, lParam);
	}
	return 0;
}

void CALLBACK TimerProc(HWND hWnd, UINT msg, UINT_PTR idevent, DWORD dwtime)
{
	int xr,yr;
	// Рисуем в совместимом контексте в памяти и копируем контекст в памяти на контекст окна.
	do {
		xr = rand();
	} while ((xr>CX)||(xr<0));
	do {
		yr = rand();
	} while ((yr>CY)||(yr<0));
	c = GetDCPenColor(hDC);
	DeleteObject(
		(HGDIOBJ)SelectObject(hDC,
		(HGDIOBJ)CreatePen(PS_INSIDEFRAME,0,
		(COLORREF)(rand()&0x00FFFFFF))));
	LineTo(hDC,xr,yr);	// рисуем линию из текущей позиции в случайную
	return;
}