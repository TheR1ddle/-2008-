Attribute VB_Name = "Модуль1"
Function main()
HWND As Byte
HWND = 0
TextWin As Variant
TextWin = "Привт"
TextInWin As Variant
TextInWin = "Здорова!"
xx As Byte
xx = 0
Declare Function MessageBoxA Lib "user32" (HWND, TextWin, TextInWin, xx) As Integer
End Function





