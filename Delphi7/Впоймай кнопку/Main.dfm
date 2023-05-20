object MainForm: TMainForm
  Left = 464
  Top = 502
  AutoScroll = False
  Caption = #1042#1087#1086#1081#1084#1072#1081' '#1082#1085#1086#1087#1082#1091
  ClientHeight = 255
  ClientWidth = 362
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 32
    Width = 314
    Height = 23
    Caption = #1050#1072#1082' '#1085#1080' '#1089#1090#1072#1088#1072#1081#1089#1103' - '#1085#1080#1095#1077#1075#1086' '#1085#1077' '#1074#1099#1081#1076#1077#1090
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clGray
    Font.Height = -21
    Font.Name = 'Times New Roman'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 26
    Top = 34
    Width = 314
    Height = 23
    Caption = #1050#1072#1082' '#1085#1080' '#1089#1090#1072#1088#1072#1081#1089#1103' - '#1085#1080#1095#1077#1075#1086' '#1085#1077' '#1074#1099#1081#1076#1077#1090
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWhite
    Font.Height = -21
    Font.Name = 'Times New Roman'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object MyFirstButton: TButton
    Left = 120
    Top = 104
    Width = 81
    Height = 25
    Caption = #1053#1072#1078#1084#1080' '#1084#1077#1085#1103
    TabOrder = 0
    OnClick = MyFirstButtonClick
    OnMouseMove = MyFirstButtonMouseMove
  end
  object EnableCheckBox: TCheckBox
    Left = 0
    Top = 0
    Width = 121
    Height = 17
    Caption = #1042#1099#1082#1083#1102#1095#1080#1090#1100' '#1082#1085#1086#1087#1082#1091
    TabOrder = 1
    OnClick = EnableCheckBoxClick
  end
end
