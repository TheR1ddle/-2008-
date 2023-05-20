object Form1: TForm1
  Left = 397
  Top = 237
  AlphaBlend = True
  AlphaBlendValue = 240
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 247
  ClientWidth = 576
  Color = clWhite
  TransparentColor = True
  TransparentColorValue = clWhite
  Font.Charset = RUSSIAN_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Lucida Sans Unicode'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnMouseDown = FormMouseDown
  OnMouseUp = FormMouseUp
  OnPaint = FormPaint
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object StaticText1: TStaticText
    Left = 232
    Top = 8
    Width = 113
    Height = 22
    BevelOuter = bvNone
    Caption = 'HTMLCopyist'
    Color = clSilver
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = 'Lucida Sans Unicode'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 0
    OnMouseDown = StaticText1MouseDown
    OnMouseUp = StaticText1MouseUp
  end
  object GroupBox1: TGroupBox
    Left = 96
    Top = 56
    Width = 385
    Height = 57
    Caption = #1050#1072#1082#1086#1081' '#1092#1072#1081#1083' '#1086#1073#1088#1072#1073#1072#1090#1099#1074#1072#1090#1100':'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 1
    OnMouseDown = GroupBox1MouseDown
    OnMouseUp = GroupBox1MouseUp
    object FileButton: TButton
      Left = 280
      Top = 24
      Width = 97
      Height = 25
      Caption = #1042#1099#1073#1088#1072#1090#1100' '#1092#1072#1081#1083
      TabOrder = 0
      OnClick = FileButtonClick
    end
    object FileEdit: TEdit
      Left = 8
      Top = 24
      Width = 265
      Height = 24
      AutoSize = False
      Color = clMoneyGreen
      TabOrder = 1
      Text = #1055#1091#1090#1100' '#1080' '#1080#1084#1103' '#1086#1073#1088#1072#1073#1072#1090#1099#1074#1072#1077#1084#1086#1075#1086' '#1092#1072#1081#1083#1072
    end
  end
  object GroupBox2: TGroupBox
    Left = 96
    Top = 128
    Width = 385
    Height = 57
    Caption = #1043#1083#1077' '#1088#1072#1079#1084#1077#1089#1090#1080#1090#1100' '#1086#1073#1088#1072#1073#1086#1090#1072#1085#1085#1099#1081' '#1092#1072#1081#1083':'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 2
    OnMouseDown = GroupBox2MouseDown
    OnMouseUp = GroupBox2MouseUp
    object CatalogButton: TButton
      Left = 280
      Top = 24
      Width = 97
      Height = 25
      Caption = #1042#1099#1073#1088#1072#1090#1100' '#1087#1072#1087#1082#1091
      TabOrder = 0
      OnClick = CatalogButtonClick
    end
    object CatalogEdit: TEdit
      Left = 8
      Top = 24
      Width = 265
      Height = 24
      AutoSize = False
      Color = clMoneyGreen
      TabOrder = 1
      Text = #1055#1091#1090#1100' '#1082' '#1087#1072#1087#1082#1077' '#1089' '#1088#1077#1079#1091#1083#1100#1090#1072#1090#1086#1084' '#1086#1073#1088#1072#1073#1086#1090#1082#1080
    end
  end
  object StartButton: TButton
    Left = 136
    Top = 192
    Width = 137
    Height = 25
    Caption = #1054#1073#1088#1072#1073#1086#1090#1072#1090#1100
    TabOrder = 3
  end
  object ExitButton: TButton
    Left = 304
    Top = 192
    Width = 137
    Height = 25
    Caption = #1042#1099#1093#1086#1076
    TabOrder = 4
    OnClick = ExitButtonClick
  end
  object OpenDialog1: TOpenDialog
    Filter = 'HTML '#1092#1072#1081#1083#1099'|*.html||*.HTML||*.htm||*.HTM'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofCreatePrompt, ofEnableSizing]
    Title = #1042#1099#1073#1086#1088' '#1086#1073#1088#1072#1073#1072#1080#1099#1074#1072#1077#1084#1086#1075#1086' '#1092#1072#1081#1083#1072
    Left = 8
  end
end
