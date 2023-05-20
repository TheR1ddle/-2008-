// ConsoleProject0.cpp : Defines the entry point for the console application.
//

#include "stdafx.h"
#include "windows.h"

_TCHAR	text1[] = _TEXT("Объекты созданы.\x0D\x0A\0");
_TCHAR	text2[] = _TEXT("Объекты уничтожены.\x0D\x0A\0");

class proba {
	int		q[100];
	_TCHAR	t[1000];
public:
	proba();
};

proba::proba()
{
	for (char i = 0; i < 100; ++i) q[i] = i;
	for (int i = 0; i < 1000; ++i) t[i] = _TEXT('C');
};

int _tmain(int argc, _TCHAR* argv[])
{
	int*	_int;
	proba*	_proba;
	DWORD	NOCW;
	HANDLE	hCO;
	
	hCO = GetStdHandle(STD_OUTPUT_HANDLE);

	_int	= new int;
	_proba	= new proba;

	WriteConsole(hCO,text1,18,&NOCW,0);

	delete _proba;
	delete _int;

	WriteConsole(hCO,text2,21,&NOCW,0);

	return 0;
}

