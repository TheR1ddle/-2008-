object AboutFrm: TAboutFrm
  Left = 189
  Top = 67
  Cursor = 1
  BorderStyle = bsToolWindow
  Caption = 'О программе'
  ClientHeight = 191
  ClientWidth = 409
  Color = clGreen
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clRed
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnClick = FormClick
  OnPaint = FormPaint
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 156
    Top = 8
    Width = 170
    Height = 20
    Cursor = 1
    Alignment = taCenter
    Caption = 'Игра в "Дурака" ver.2.5'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = FormClick
  end
  object Label3: TLabel
    Left = 164
    Top = 33
    Width = 155
    Height = 16
    Cursor = 1
    Caption = 'Автор: Меньшов Сергей'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = FormClick
  end
  object Label4: TLabel
    Left = 184
    Top = 61
    Width = 114
    Height = 16
    Cursor = 1
    Caption = 'Кызылорда 2002г.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = FormClick
  end
  object Panel2: TPanel
    Left = 88
    Top = 80
    Width = 316
    Height = 105
    Cursor = 2
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsUnderline]
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 7
      Top = 8
      Width = 294
      Height = 16
      Cursor = 2
      Caption = 'e-mail автора (ваши пожелания и посылания):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 7
      Top = 56
      Width = 259
      Height = 16
      Cursor = 2
      Caption = 'Дополнительная информация на сайте:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton1: TSpeedButton
      Left = 211
      Top = 75
      Width = 96
      Height = 22
      Cursor = 1
      Caption = 'Выход на сайт'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = SpeedButton1Click
    end
    object Edit1: TEdit
      Left = 20
      Top = 29
      Width = 190
      Height = 24
      BorderStyle = bsNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = 'menshov_s@mail.ru'
    end
    object Edit2: TEdit
      Left = 20
      Top = 77
      Width = 190
      Height = 24
      BorderStyle = bsNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'http://sekator13.narod.ru'
    end
  end
end
