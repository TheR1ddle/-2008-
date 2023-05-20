object Form1: TForm1
  Left = 214
  Top = 147
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'DirectInput 8: Игровые устройства'
  ClientHeight = 318
  ClientWidth = 377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object lbInfo: TLabel
    Left = 8
    Top = 8
    Width = 26
    Height = 13
    Caption = 'lbInfo'
  end
  object btnClose: TButton
    Left = 294
    Top = 288
    Width = 75
    Height = 23
    Caption = 'Закрыть'
    TabOrder = 0
    OnClick = btnCloseClick
  end
  object gb1: TGroupBox
    Left = 8
    Top = 32
    Width = 145
    Height = 161
    Caption = 'Оси (X и Y)'
    TabOrder = 1
    object Bevel1: TBevel
      Left = 22
      Top = 30
      Width = 104
      Height = 104
    end
    object imView: TImage
      Left = 24
      Top = 32
      Width = 100
      Height = 100
    end
  end
  object gb2: TGroupBox
    Left = 160
    Top = 32
    Width = 209
    Height = 57
    Caption = 'Калибровка'
    TabOrder = 2
    object lb1: TLabel
      Left = 16
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Ось X:'
    end
    object lb2: TLabel
      Left = 16
      Top = 32
      Width = 33
      Height = 13
      Caption = 'Ось Y:'
    end
    object lbXAxis: TLabel
      Left = 80
      Top = 16
      Width = 34
      Height = 13
      Caption = 'lbXAxis'
    end
    object lbYAxis: TLabel
      Left = 80
      Top = 32
      Width = 34
      Height = 13
      Caption = 'lbYAxis'
    end
  end
  object gb3: TGroupBox
    Left = 8
    Top = 200
    Width = 361
    Height = 81
    Caption = 'Кнопки'
    TabOrder = 3
    object lbIndex: TLabel
      Left = 8
      Top = 24
      Width = 49
      Height = 13
      Caption = 'Индексы:'
    end
    object lbButtons: TLabel
      Left = 64
      Top = 24
      Width = 289
      Height = 13
      AutoSize = False
      Caption = 'lbButtons'
    end
  end
  object gb4: TGroupBox
    Left = 160
    Top = 96
    Width = 209
    Height = 97
    Caption = 'Калибровка'
    TabOrder = 4
    object Label1: TLabel
      Left = 16
      Top = 20
      Width = 54
      Height = 13
      Caption = 'DeadZone:'
    end
    object Label2: TLabel
      Left = 16
      Top = 60
      Width = 51
      Height = 13
      Caption = 'Saturation:'
    end
    object tbDeadZone: TTrackBar
      Left = 80
      Top = 16
      Width = 121
      Height = 33
      Max = 5
      Orientation = trHorizontal
      PageSize = 0
      Frequency = 1
      Position = 0
      SelEnd = 0
      SelStart = 0
      TabOrder = 0
      ThumbLength = 23
      TickMarks = tmBottomRight
      TickStyle = tsAuto
      OnChange = tbDeadZoneChange
    end
    object tbSaturation: TTrackBar
      Left = 80
      Top = 56
      Width = 121
      Height = 33
      Max = 5
      Orientation = trHorizontal
      PageSize = 0
      Frequency = 1
      Position = 3
      SelEnd = 0
      SelStart = 0
      TabOrder = 1
      ThumbLength = 23
      TickMarks = tmBottomRight
      TickStyle = tsAuto
      OnChange = tbSaturationChange
    end
  end
end
