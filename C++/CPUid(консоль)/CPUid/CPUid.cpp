/*
	Консольная программа идентификации процессора основанная на чистом API и вызовах CPUid.
Начата: 06.02.2008г. Завершена: 00.02.2008г.							Автор: Казаков Н.Ю.
*/

#include "CPUid.h"

// Определяет поддержку процессором команды CPUid
bool YesNoCPUid()
{
	bool YesNo = false;
	__asm
	{
		push	eax

		pushfd
		pop		eax
		bt		eax,21
		jnc		_No
		mov		[YesNo],0
	_No:
		
		pop		eax
	}
	return YesNo;
}

void TestCPU()
{
	unsigned long int MaxValueEAX;
	if(YesNoCPUid())
	{
		CallCPUid(0);
		for(unsigned long
	}
	return;
}

void WndMain()
{
	// Содаём окно консоли
	AllocConsole();

	// Получаем идентификатор вывода
	StdOut = GetStdHandle(STD_OUTPUT_HANDLE);
	
	// Получаем идентификатор ввода
	StdIn = GetStdHandle(STD_INPUT_HANDLE);

	// Устанавливаем атрибуты цвета фона и текста (зелёный тескт на чёрном фоне)
	SetConsoleTextAttribute(StdOut,
		FOREGROUND_GREEN+FOREGROUND_BLUE+FOREGROUND_RED/*+FOREGROUND_INTENSITY*/);

	// Изменяем строку заголовка терминала
	SetConsoleTitle((LPCWSTR)L"	C P U i d ");

	// Установим курсор в начальную позицию
	SetConsoleCursorPosition(StdOut,coord);

	// Выведим приветствие
	_WriteConsole(Greeting,nNumberCharGreeting);

	// Определим системное время и дату
	GetSystemTime(lpSystemTime);

	////////////////// Выведим системную дату и время на консоль //////////////////////////////////

	// Установим цвета фона и текста для даты и ивремени
	SetConsoleTextAttribute(StdOut,FOREGROUND_BLUE+FOREGROUND_INTENSITY);

	// 5 пробелов
	nSimbol(5,&Space);

	// Слово "Старт:"
	_WriteConsole(StartString,7); 

	// Время

	// Часы
	Number(lpSystemTime->wHour,2);
	// Разделитель часов и минут
	_WriteConsole(&colon,1);	

	// Минуты
	Number(lpSystemTime->wMinute,2);

	// Отступ между датой и временем
	nSimbol(2,&Space);

	// Дата

	// День недели
	_WriteConsole(&Weekday[lpSystemTime->wDayOfWeek][0],11);

	// Отступ
	nSimbol(1,&Space);

	// Число
	Number(lpSystemTime->wDay,2);

	// Разделитель
	nSimbol(1,&Space);

	// Месяц
	_WriteConsole(&Month[(lpSystemTime->wMonth - 1)][0],8);

	// Отступ
	nSimbol(1,&Space);

	// Год
	Number(lpSystemTime->wYear,4);
	wchar_t g[] = L"г.";
	_WriteConsole(&g,2);

	// Отступ в 2-е строки
	nSimbol(2,&NewString);

	// Нулевой символ
	wchar_t Nil = '\x0';
	nSimbol(1,&Nil);

	// Устанавливаем атрибуты цвета фона и текста (зелёный тескт на чёрном фоне)
	SetConsoleTextAttribute(StdOut,FOREGROUND_GREEN+FOREGROUND_INTENSITY);
	///////////////////////////////////////////////////////////////////////////////////////////////

	// ... Получение и вывод инфрмации о процессоре ...
	TestCPU();

	EndLine();

/*	bool end;	// Признак завершения цикла
	do
	{
		switch(EndLine())
		{
			// Нажата любая кнопка с русской/английской раскладкой с изображением "Е"
			case (wchar_t)L'E': // англ.
			case (wchar_t)L'e': // англ.
			case (wchar_t)L't': // англ.
			case (wchar_t)L'T': // англ.
			case (wchar_t)L'Е': // рус.
			case (wchar_t)L'е': // рус.
			case (wchar_t)L'ё': // рус.
			case (wchar_t)L'Ё': // рус.
			case (wchar_t)L'У': // рус.
			case (wchar_t)L'у': // рус.
				end = true;
				break;
			// Нажата любая кнопка с изображением "S"
			case (wchar_t)L'S': // англ.
			case (wchar_t)L's': // англ.
			case (wchar_t)L'Ы': // рус.
			case (wchar_t)L'ы': // рус.
				end =true;
				SaveResult();	// Сохраним результат в файл
				break;
			default:
					end = false;
					NotCorrectEnter();
		}
	} while(!end);	// Пока пользователь не введёт верного значения*/

	return;	// Выход из приложения
}

void Number(WORD word, unsigned char NumGlow)
{
	WORD W = word;
	float Glow = 0.1F;
	wchar_t Sim;

	#define O 0x0030	// 0x0030 - это '0' в UNICODE'е
	
	for(; NumGlow != 0; --NumGlow) Glow = Glow * 10;
	for(; Glow >= 1; Glow = Glow / 10)
		for(unsigned char Fig = 0; Fig < 10; ++Fig)
		{	
			if((W - ((WORD)((Fig * Glow) + Glow))) < 0)
				{
					Sim = Fig + O;
					nSimbol(1,&Sim);
					W = W - ((WORD)(Fig * Glow));
					break;
				}
		}
}

void nSimbol(unsigned char Quantity, const void *lpSimbol)
{
	unsigned char Q = Quantity;

	for(; Q !=0; --Q) _WriteConsole(lpSimbol,1);
}

BOOL _WriteConsole(const void *lpBuffer,DWORD nNumberOfCharsToWrite)
{
	unsigned long int NumOfChWrit = 0;	// количество реально выведенных символов
	unsigned long int *lpNumOfChWrit = &NumOfChWrit;

	BOOL WC = WriteConsole(StdOut,lpBuffer,nNumberOfCharsToWrite,lpNumOfChWrit,0);

	return WC;
}

/*void NotCorrectEnter()
{
	// Устанавливаем атрибуты цвета фона и текста (красный тескт на чёрном фоне)
	SetConsoleTextAttribute(StdOut,FOREGROUND_RED+FOREGROUND_INTENSITY);

	// Выведим сообщение о некорректном вводе
	_WriteConsole(NotCorrect,nNumberCharNotCorrect);

	// Возвратим прежние атрибуты (зелёный тескт на чёрном фоне)
	SetConsoleTextAttribute(StdOut,FOREGROUND_GREEN+FOREGROUND_INTENSITY);

	return;
}*/

wchar_t EndLine()
{
	wchar_t CharBuffer;	// буффер для прочитанного с консоли символа
	wchar_t *lpCharBuffer = &CharBuffer;

	// Выведим прощание (выбор действия перед выходом)
	_WriteConsole(Farewell,nNumberCharFarewell);

	// Сбросим значение всех флагов, определяющих режим ввода терминала
	SetConsoleMode(StdIn,(unsigned long int)0);

	// Прочитаем один символ с клавиатуры (пока символа нет - пауза)
	ReadConsole(StdIn,(LPVOID)lpCharBuffer,1,lpNumberOfCharRead,0);

	return CharBuffer;
}

void CallCPUid(unsigned long int _EAX)
{
	__asm
	{
		pushad
		pushfd
		mov		eax,_EAX
		cpuid
		mov		CPUidInfo._EAX,eax
		mov		CPUidInfo._EBX,ebx
		mov		CPUidInfo._ECX,ecx
		mov		CPUidInfo._EDX,edx
		popfd
		popad
	}
}