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
    Height = 161
    Caption = 'Состояние элементов управления'
    TabOrder = 2
    object lb1: TLabel
      Left = 16
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Ось X:'
      Enabled = False
    end
    object lb2: TLabel
      Left = 16
      Top = 32
      Width = 33
      Height = 13
      Caption = 'Ось Y:'
      Enabled = False
    end
    object lb3: TLabel
      Left = 16
      Top = 48
      Width = 33
      Height = 13
      Caption = 'Ось Z:'
      Enabled = False
    end
    object lbXAxis: TLabel
      Left = 104
      Top = 16
      Width = 34
      Height = 13
      Caption = 'lbXAxis'
      Enabled = False
    end
    object lbYAxis: TLabel
      Left = 104
      Top = 32
      Width = 34
      Height = 13
      Caption = 'lbYAxis'
      Enabled = False
    end
    object lbZAxis: TLabel
      Left = 104
      Top = 48
      Width = 34
      Height = 13
      Caption = 'lbZAxis'
      Enabled = False
    end
    object lb4: TLabel
      Left = 16
      Top = 64
      Width = 71
      Height = 13
      Caption = 'Поворот по X:'
      Enabled = False
    end
    object lb5: TLabel
      Left = 16
      Top = 80
      Width = 71
      Height = 13
      Caption = 'Поворот по Y:'
      Enabled = False
    end
    object lb6: TLabel
      Left = 16
      Top = 96
      Width = 71
      Height = 13
      Caption = 'Поворот по Z:'
      Enabled = False
    end
    object lb7: TLabel
      Left = 16
      Top = 112
      Width = 52
      Height = 13
      Caption = 'Слайдер1:'
      Enabled = False
    end
    object lbXRot: TLabel
      Left = 104
      Top = 64
      Width = 32
      Height = 13
      Caption = 'lbXRot'
      Enabled = False
    end
    object lbYRot: TLabel
      Left = 104
      Top = 80
      Width = 32
      Height = 13
      Caption = 'lbYRot'
      Enabled = False
    end
    object lbZRot: TLabel
      Left = 104
      Top = 96
      Width = 32
      Height = 13
      Caption = 'lbZRot'
      Enabled = False
    end
    object lbSlider1: TLabel
      Left = 104
      Top = 128
      Width = 40
      Height = 13
      Caption = 'lbSlider1'
      Enabled = False
    end
    object lb8: TLabel
      Left = 16
      Top = 128
      Width = 52
      Height = 13
      Caption = 'Слайдер2:'
      Enabled = False
    end
    object lbSlider2: TLabel
      Left = 104
      Top = 112
      Width = 40
      Height = 13
      Caption = 'lbSlider1'
      Enabled = False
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
end
