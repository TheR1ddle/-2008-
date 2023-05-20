// Graphics1.cpp : Defines the entry point for the application.
//

#include "stdafx.h"
#include "Graphics1.h"

#define MAX_LOADSTRING 100

// Global Variables:
HINSTANCE hInst;								// current instance
TCHAR szTitle[MAX_LOADSTRING];					// The title bar text
TCHAR szWindowClass[MAX_LOADSTRING];			// the main window class name

HDC hDC, hCDC;	// хэндл контекста устройства (окна) и совместимого контекста устройства
HBITMAP hB;	// хэндл битмапа
int x,y;	// текущая позиция точки
bool per = true;	// направление перемещения (если true - по Y)
RECT rect;	// границы клиентской области


// Forward declarations of functions included in this code module:
ATOM				MyRegisterClass(HINSTANCE hInstance);
BOOL				InitInstance(HINSTANCE, int);
LRESULT CALLBACK	WndProc(HWND, UINT, WPARAM, LPARAM);
INT_PTR CALLBACK	About(HWND, UINT, WPARAM, LPARAM);
void CALLBACK		TimerProc(HWND, UINT, UINT, DWORD);	// процедура таймера

int APIENTRY _tWinMain(HINSTANCE hInstance,
                     HINSTANCE hPrevInstance,
                     LPTSTR    lpCmdLine,
                     int       nCmdShow)
{
	UNREFERENCED_PARAMETER(hPrevInstance);
	UNREFERENCED_PARAMETER(lpCmdLine);

 	// TODO: Place code here.
	MSG msg;
	HACCEL hAccelTable;

	// Initialize global strings
	LoadString(hInstance, IDS_APP_TITLE, szTitle, MAX_LOADSTRING);
	LoadString(hInstance, IDC_GRAPHICS1, szWindowClass, MAX_LOADSTRING);
	MyRegisterClass(hInstance);

	// Perform application initialization:
	if (!InitInstance (hInstance, nCmdShow))
	{
		return FALSE;
	}

	hAccelTable = LoadAccelerators(hInstance, MAKEINTRESOURCE(IDC_GRAPHICS1));	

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
//  FUNCTION: MyRegisterClass()
//
//  PURPOSE: Registers the window class.
//
//  COMMENTS:
//
//    This function and its usage are only necessary if you want this code
//    to be compatible with Win32 systems prior to the 'RegisterClassEx'
//    function that was added to Windows 95. It is important to call this function
//    so that the application will get 'well formed' small icons associated
//    with it.
//
ATOM MyRegisterClass(HINSTANCE hInstance)
{
	WNDCLASSEX wcex;

	wcex.cbSize = sizeof(WNDCLASSEX);

	wcex.style			= CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
	wcex.lpfnWndProc	= WndProc;
	wcex.cbClsExtra		= 0;
	wcex.cbWndExtra		= 0;
	wcex.hInstance		= hInstance;
	wcex.hIcon			= LoadIcon(hInstance, MAKEINTRESOURCE(IDI_GRAPHICS1));
	wcex.hCursor		= LoadCursor(NULL, IDC_ARROW);
	wcex.hbrBackground	= (HBRUSH)(COLOR_WINDOW+1);
	wcex.lpszMenuName	= MAKEINTRESOURCE(IDC_GRAPHICS1);
	wcex.lpszClassName	= szWindowClass;
	wcex.hIconSm		= LoadIcon(wcex.hInstance, MAKEINTRESOURCE(IDI_SMALL));

	return RegisterClassEx(&wcex);
}

//
//   FUNCTION: InitInstance(HINSTANCE, int)
//
//   PURPOSE: Saves instance handle and creates main window
//
//   COMMENTS:
//
//        In this function, we save the instance handle in a global variable and
//        create and display the main program window.
//
BOOL InitInstance(HINSTANCE hInstance, int nCmdShow)
{
   HWND hWnd;

   hInst = hInstance; // Store instance handle in our global variable

   hWnd = CreateWindow(szWindowClass, szTitle, WS_OVERLAPPEDWINDOW,
      CW_USEDEFAULT, 0, CW_USEDEFAULT, 0, NULL, NULL, hInstance, NULL);

   if (!hWnd)
   {
      return FALSE;
   }

   ShowWindow(hWnd, nCmdShow);
   UpdateWindow(hWnd);

   return TRUE;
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
	PAINTSTRUCT ps;
	HDC hdc;

	switch (message)
	{
	case WM_CREATE:
		// Подготовка к рисованию
		hDC = GetDC(hWnd);
		GetClientRect(hWnd,&rect);
		hB = CreateCompatibleBitmap(hDC,rect.right,rect.bottom);
		hCDC = CreateCompatibleDC(hDC);
		SelectObject(hCDC,(HGDIOBJ)hB);
		//SetBkColor(hCDC,(COLORREF)0);	// цвет фона - чёрный
		x = rect.right/2;
		y = rect.bottom/2;
		MoveToEx(hCDC,x,y,NULL);	// начальная точка - центр клиенской области окна
		break;
	case WM_ACTIVATE:
		// Запуск таймера
		SetTimer(hWnd,1,500,(TIMERPROC)TimerProc);
		break;
	case WM_COMMAND:
		wmId    = LOWORD(wParam);
		wmEvent = HIWORD(wParam);
		// Parse the menu selections:
		switch (wmId)
		{
		case IDM_ABOUT:
			DialogBox(hInst, MAKEINTRESOURCE(IDD_ABOUTBOX), hWnd, About);
			break;
		case IDM_EXIT:
			KillTimer(hWnd,1);
			DeleteDC(hCDC);
			DeleteObject((HGDIOBJ)hB);
			DestroyWindow(hWnd);
			break;
		default:
			return DefWindowProc(hWnd, message, wParam, lParam);
		}
		break;
	case WM_PAINT:
		hdc = BeginPaint(hWnd, &ps);
		// TODO: Add any drawing code here...
		EndPaint(hWnd, &ps);
		break;
	case WM_DESTROY:
		PostQuitMessage(0);
		break;
	default:
		return DefWindowProc(hWnd, message, wParam, lParam);
	}
	return 0;
}

// Message handler for about box.
INT_PTR CALLBACK About(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
	UNREFERENCED_PARAMETER(lParam);
	switch (message)
	{
	case WM_INITDIALOG:
		return (INT_PTR)TRUE;

	case WM_COMMAND:
		if (LOWORD(wParam) == IDOK || LOWORD(wParam) == IDCANCEL)
		{
			EndDialog(hDlg, LOWORD(wParam));
			return (INT_PTR)TRUE;
		}
		break;
	}
	return (INT_PTR)FALSE;
}

void CALLBACK TimerProc(HWND hwnd, UINT uMsg, UINT idEvent, DWORD dwTime)
{
	COLORREF color = 0;	// текущий цвет точки
	int c;	// направление смещения

	/*// Рисуем точку следующего цвета рядом с предыдущей точкой смещённую в случайном направлении
	color = GetDCPenColor(hCDC);
	// Изменение цвета
	DeleteObject(
		(HGDIOBJ)SelectObject(hCDC,
		(HGDIOBJ)CreatePen(PS_INSIDEFRAME,0,
		(COLORREF)((color+1)&0x00FFFFFF))));
	// Вычисление направления
	/*	Если последнее движение по X то двигаемся по Y и наоборот, если движения небыло движемся по Y.
	Если c > 0 - увеличиваем координату на 1 иначе уменьшаем.
	Если находимся у края окна и выбрано движение за край - движемся в противоположную сторону. */
	c = rand();
	if (per)
	{
		// Движение по Y
		if (c>0) ++y;
		else --y;
		if (y==rect.bottom) { --y; --y; }
		else if (y==0) { ++y; ++y; }
	} else
	{
		// Движение по X
		if (c>0) ++x;
		else --x;
		if (x==rect.right) { --x; --x; }
		else if (x==0) { ++x; ++x; }
	}
	per=!per;
	// Рисуем
	LineTo(hCDC,x,y);
	// Копируем изображение из hCDC на hDC
	SelectObject(hDC,hB);
	BitBlt(hDC,0,0,rect.right,rect.bottom,hCDC,0,0,PATCOPY);
	SelectObject(hCDC,hB);
	return;
}