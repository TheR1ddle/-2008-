// InjectedLibrary.cpp : Defines the entry point for the DLL application.
//

/*
	Этот модуль предназначен для запуска из удалённого процесса.
Когда эта библиотека подключена к процессу, она запускает дочерний поток
и изменяет работу приложения.
*/

#include "stdafx.h"
#include "InjectedLibrary.h"

DWORD WINAPI ThreadMain(LPVOID lpParameter); // Главная функция птока


#ifdef _MANAGED
#pragma managed(push, off)
#endif

TCHAR name[255]; // буфер для хранения имени
HMODULE hExtModule; // дескриптор загрузившего нас приложения
DWORD ID_Thread; // дескриптор создаваемого потока

BOOL APIENTRY DllMain( HMODULE hModule,
                       DWORD  ul_reason_for_call,
                       LPVOID lpReserved
					 )
{
	switch (ul_reason_for_call)
	{
	case DLL_PROCESS_ATTACH: // Если нас подключили... :)
		// определим имя модуля, который содержит данный процесс
		if (GetModuleFileName(NULL,(LPWCH)&name,(sizeof(TCHAR)/sizeof(name))) == 0){
			MessageBox(NULL,(LPCWSTR)"GetModuleFileName",(LPCWSTR)"Ошибка в DLL_PROCESS_ATTACH",MB_OK); break;}

		// определим дескриптор загрузившего нас модуля
		hExtModule = GetModuleHandle((LPCWSTR)&name);
		if (hExtModule == 0){MessageBox(NULL,(LPCWSTR)"GetModuleHandle",(LPCWSTR)"Ошибка в DLL_PROCESS_ATTACH",MB_OK); break;}

		// запустим рабочий поток
		if (CreateThread(NULL,0,(LPTHREAD_START_ROUTINE)ThreadMain,hExtModule,0,&ID_Thread) == 0){
			MessageBox(NULL,(LPCWSTR)"CreateThread",(LPCWSTR)"Ошибка в DLL_PROCESS_ATTACH",MB_OK); break;}

	case DLL_PROCESS_DETACH:
		// завершим наш процесс

		break;
	}
    return TRUE;
}

#ifdef _MANAGED
#pragma managed(pop)
#endif

DWORD WINAPI ThreadMain(LPVOID lpParameter) // Главная функция птока
{

	return true;
}