;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Шаблон GUI программы для FASM под Win32                                     ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;*****************************************************************************;
;       Заголовок программы                                                   ;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++;
; format  PE  GUI 4.0      at 7000000h on 'name.exe'                          ;
;       ИЛИ                                                                   ;
; format  PE  GUI 4.0 DLL  at 7000000h on 'name.exe'                          ;
;                                                                             ;
; Начиная со слова "at" необязательные параеметры (рекомендуемый адрес для    ;
; загрузки в память и имя выходного файла, если оно должно отличаться от      ;
; имени компилируемого файла)                                                 ;
;                                                                             ;
; entry   START                                                               ;
;*****************************************************************************;

;*****************************************************************************;
;       Необходимые заголовочные файлы                                        ;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++;
; Кодировка для UNICODE                                                       ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\ENCODING\WIN1251.INC';
									      ;
; Нужные заголовочные файлы для программирования под Win32                    ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\win32wxp.inc'	      ;
									      ;
; Мои макросы                                                                 ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\MACRO\MyMacro.inc'   ;
									      ;
; Параметры вызовов процедур API                                              ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\ADVAPI32.INC' ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\COMCTL32.INC' ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\COMDLG32.INC' ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\GDI32.INC'    ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\KERNEL32.INC' ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\SHELL32.INC'  ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\USER32.INC'   ;
 include 'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\PCOUNT\WSOCK32.INC'  ;
;*****************************************************************************;

;*****************************************************************************;
;       Шаблон кода программы                                                 ;
;-----------------------------------------------------------------------------;
;       Необходимо раскомментировать элементы присутствующие в                ;
; проекте и отредактировать пути                                              ;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++;

;=======ЭТИ СЕКЦИИИ МОЖНО РАЗМЕСТИТЬ В ОДНОЙ==================================;
; section 'NameSection' code readable writeable executable                    ;

;-------КОНСТАНТЫ-------------------------------------------------------------;
; section 'NameConstSection' data readable                                    ;
;                                                                             ;
;       Файл(ы) с объявлением констант                                        ;
; include '\CONST.INC'                                                        ;
;-----------------------------------------------------------------------------;

;-------ПЕРЕМЕННЫЕ И КОНСТАНТЫ------------------------------------------------;
; section 'NameDataSection' data readable writeable                           ;
;                                                                             ;
;       Файл(ы) с объявлением переменных и констант                           ;
; include '\DATA.INC'                                                         ;
;-----------------------------------------------------------------------------;

;-------КОД ПРОГРАММЫ---------------------------------------------------------;
; section 'NameCodeSection' code readable writeable executable                ;
;                                                                             ;
;       Моя библиотека функций                                                ;
; include 'C:\Documents and Settings\Никита Юрьевич\Мои документы\Компьютер'\ ;
;         #'Програмирование\Программы\Assembler\Win32\programming.inc'        ;
;                                                                             ;
;       Файл с точкой входа или главный модуль (для DLL)                                                   ;
; include '\MAIN.INC'                                                         ;
;                                                                             ;
;       Другие файлы с кодом программы                                        ;
; include '\*.INC'                                                            ;
;-----------------------------------------------------------------------------;

;=============================================================================;

;=======ЭТИ СЕКЦИИ НЕЛЬЗЯ РАЗМЕСТИТЬ В ОДНОЙ СЕКЦИИИ==========================;

;-------ТАБЛИЦА ИМПОРТА-------------------------------------------------------;
; section 'NameImportSection' import data readable writeable                  ;
;                                                                             ;
;  library kernel32,'KERNEL32.DLL',\                                          ;
;         user32,'USER32.DLL'                                                 ;
;                                                                             ;
;  include  'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\APIW\KERNEL32.INC';
;  include  'C:\SOFT\КОМПИЛЯТОРЫ\Assembler\FASM1.65\INCLUDE\APIW\USER32.INC'  ;
;-----------------------------------------------------------------------------;

;-------ТАБЛИЦА ЭКСПОРТА------------------------------------------------------;
;                                                                             ;
; section 'NameExportSection' export data readable                            ;
;                                                                             ;
;   export 'ERRORMSG.DLL',\                                                   ;
;          ShowErrorMessage,'ShowErrorMessage',\                              ;
;          ShowLastError,'ShowLastError'                                      ;
;-----------------------------------------------------------------------------;

;-------РЕСУРСЫ---------------------------------------------------------------;
; section 'NameResourceSection' data readable resource from 'name.res'        ;
;                   ИЛИ                                                       ;
; section 'NameResourceSection' resource data readable                        ;
;                                                                             ;
;                                                                             ;
;  ; resource directory                                                       ;
;                                                                             ;
;  directory RT_MENU,menus,\                                                  ;
;            RT_ICON,icons,\                                                  ;
;            RT_GROUP_ICON,group_icons,\                                      ;
;            RT_VERSION,versions                                              ;
;                                                                             ;
;  ; resource subdirectories                                                  ;
;                                                                             ;
;  resource menus,\                                                           ;
;           37,LANG_ENGLISH+SUBLANG_DEFAULT,main_menu                         ;
;                                                                             ;
;  resource icons,\                                                           ;
;           1,LANG_NEUTRAL,icon_data                                          ;
;                                                                             ;
;  resource group_icons,\                                                     ;
;           17,LANG_NEUTRAL,main_icon                                         ;
;                                                                             ;
;  resource versions,\                                                        ;
;           1,LANG_NEUTRAL,version                                            ;
;                                                                             ;
;  menu main_menu                                                             ;
;       menuitem '&File',0,MFR_POPUP                                          ;
;                menuitem '&New',IDM_NEW                                      ;
;                menuseparator                                                ;
;                menuitem 'E&xit',IDM_EXIT,MFR_END                            ;
;       menuitem '&Help',0,MFR_POPUP + MFR_END                                ;
;                menuitem '&About...',IDM_ABOUT,MFR_END                       ;
;                                                                             ;
;  icon main_icon,icon_data,'minipad.ico'                                     ;
;                                                                             ;
;  versioninfo version,VOS__WINDOWS32,VFT_APP,VFT2_UNKNOWN,LANG_ENGLISH+\     ;
;                                                        SUBLANG_DEFAULT,0,\  ;
;              'FileDescription','MiniPad - example program',\                ;
;              'LegalCopyright','No rights reserved.',\                       ;
;              'FileVersion','1.0',\                                          ;
;              'ProductVersion','1.0',\                                       ;
;              'OriginalFilename','MINIPAD.EXE'                               ;
;-----------------------------------------------------------------------------;

;-------ТАБЛИЦА ПЕРХОДОВ------------------------------------------------------;
; Позволяет системе запускать програму разместив её не по установленному
; адресу (обязательно должна называться "reloc")

; section '.reloc' data discardable fixups
;-----------------------------------------------------------------------------;

;=============================================================================;

;*****************************************************************************;