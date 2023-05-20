// Graphics0.cpp : Defines the entry point for the application.
//

#include "stdafx.h"
#include "Graphics0.h"

#define MAX_LOADSTRING 100

/*
		План действий:
1.	Получение хэндла контекста устройства { hDC = GetWindowDC(hWnd)}
2.	Получение хэндла bitmap`а, который будет отображаться в окне { hB = CreateCompatibleBitmap(...)}
3.	Получение совместимого с hDC контекста устройства в памяти { hCDC = GeyCompatibleDC(...)}
4.	Выбор изображения (hB) как текущего для контекста в памяти SelectObject(hCDC,hB)}
5.	Копирование изображения контекста в памяти (hCDC) на контекст устройства (hDC) { BitBlt(...)}
6.	Удаление совместимого контекста (hCDC) { DeleteDC(...)}
7.	Удаление bitmap`а из памяти
8.	Освобождение контекста устройства (hDC).

	Между пунктами 4 и 5 происходит рисование в контексте (hCDC) в цикле (4-рисование-5-4-...).
Пример можно посмотреть в Win32hlp найдя: Capturing an Image
*/

TCHAR szWindowClass	TEXT("Graphics0");
int nWidth, nHeight;	// ширина и высота рабочего стола и окна
bool start = true;	// признак первой активизации окна
HDC hDC;	// дескриптор контекста окна
void *lpBits0, *lpBits1;	// Указатель на битмап размером с рабочий стол

// Forward declarations of functions included in this code module:
LRESULT CALLBACK	WndProc(HWND, UINT, WPARAM, LPARAM);

int APIENTRY _tWinMain(HINSTANCE hInstance,
                     HINSTANCE hPrevInstance,
                     LPTSTR    lpCmdLine,
                     int       nCmdShow)
{
 	// TODO: Place code here.
	MSG msg;
	HACCEL hAccelTable;

	hAccelTable = LoadAccelerators(hInstance, MAKEINTRESOURCE(IDC_GRAPHICS0));

	WNDCLASSEX wcex;

	wcex.cbSize = sizeof(WNDCLASSEX);

	wcex.style			= CS_OWNDC | CS_PARENTDC | CS_BYTEALIGNCLIENT | CS_BYTEALIGNWINDOW;
	wcex.lpfnWndProc	= WndProc;
	wcex.cbClsExtra		= 0;
	wcex.cbWndExtra		= 0;
	wcex.hInstance		= hInstance;
	wcex.hIcon			= NULL;
	wcex.hCursor		= NULL;
	wcex.hbrBackground	= (HBRUSH)(COLOR_BTNFACE);
	wcex.lpszMenuName	= NULL;
	wcex.lpszClassName	= szWindowClass;
	wcex.hIconSm		= NULL;

	RegisterClassEx(&wcex);

	nWidth	= GetSystemMetrics(SM_CXSCREEN);
	nHeight	= GetSystemMetrics(SM_CYSCREEN);

	CreateWindow(szWindowClass, NULL, WS_CLIPCHILDREN | WS_CLIPSIBLINGS | WS_VISIBLE,
		0, 0, nWidth, nHeight, NULL, NULL, hInstance, NULL);

	// Main message loop:
	while (GetMessage(&msg, NULL, 0, 0))
	{
		if (!TranslateAccelerator(msg.hwnd, hAccelTable, &msg))
		{
			TranslateMessage(&msg);
			DispatchMessage(&msg);
		}
	}

	return (int) msg.wParam;
}

//
//  FUNCTION: WndProc(HWND, UINT, WPARAM, LPARAM)
//
//  PURPOSE:  Processes messages for the main window.
//
//  WM_COMMAND	- process the application menu
//  WM_PAINT	- Paint the main window
//  WM_DESTROY	- post a quit message and return
//
//
LRESULT CALLBACK WndProc(HWND hWnd, UINT message, WPARAM wParam, LPARAM lParam)
{
	int wmId, wmEvent;

	switch (message)
	{
	case WM_ACTIVATE:
		if ((LOWORD(wParam)==WA_ACTIVE)&&(start)) {
			ShowWindow(hWnd,SW_MAXIMIZE);
			!start;
			hDC = GetWindowDC(NULL);	// получаем дескриптор экрана
			lpBits0 = VirtualAlloc(NULL,(sizeof(unsigned long int)*nWidth*nHeight),
				MEM_RESERVE | MEM_COMMIT,PAGE_READWRITE);	// выделение памяти для битмапа
			CreateBitmap(nWidth,nHeight,1,32,lpBits0);
			lpBits1 = VirtualAlloc(NULL,(sizeof(unsigned long int)*nWidth*nHeight),
				MEM_RESERVE | MEM_COMMIT,PAGE_READWRITE);	// выделение памяти для битмапа
			CreateBitmap(nWidth,nHeight,1,32,lpBits1);
		}
		break;
	case WM_COMMAND:
		wmId    = LOWORD(wParam);
		wmEvent = HIWORD(wParam);
		// Parse the menu selections:
		switch (wmId)
		{
		case VK_ESCAPE:
			SendMessage(hWnd,WM_DESTROY,0,0);
			break;
		default:
			return DefWindowProc(hWnd, message, wParam, lParam);
		}
		break;
	case WM_DESTROY:
		VirtualFree(lpBits0,NULL,MEM_RELEASE);
		VirtualFree(lpBits1,NULL,MEM_RELEASE);
		PostQuitMessage(0);
		break;
	default:
		return DefWindowProc(hWnd, message, wParam, lParam);
	}
	return 0;
}