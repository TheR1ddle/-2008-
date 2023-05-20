object MainFrm: TMainFrm
  Left = 0
  Top = 0
  Cursor = 2
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Игра в "Дурака" ver.2.5'
  ClientHeight = 414
  ClientWidth = 632
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnPaint = FormPaint
  PixelsPerInch = 96
  TextHeight = 13
  object OkBtn: TBitBtn
    Left = 490
    Top = 313
    Width = 140
    Height = 50
    Cursor = 1
    Caption = 'Старт'
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clMaroon
    Font.Height = -24
    Font.Name = 'Times New Roman'
    Font.Style = [fsItalic]
    ParentFont = False
    TabOrder = 0
    OnClick = OkBtnClick
  end
  object MsgPanel: TPanel
    Tag = 6
    Left = 0
    Top = 364
    Width = 632
    Height = 50
    Align = alBottom
    BevelOuter = bvNone
    BorderStyle = bsSingle
    Caption = 'Новая игра (F5)'
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clNavy
    Font.Height = -32
    Font.Name = 'Times New Roman'
    Font.Style = [fsItalic, fsUnderline]
    ParentColor = True
    ParentFont = False
    TabOrder = 1
    OnDblClick = MsgPanelDblClick
  end
  object MainMenu: TMainMenu
    Left = 280
    Top = 96
    object N1: TMenuItem
      Caption = '&Игра'
      ShortCut = 112
      object StartMI: TMenuItem
        Caption = 'Новая игра'
        ShortCut = 116
        OnClick = StartMIClick
      end
      object SbrosMI: TMenuItem
        Caption = 'Сброшенные...'
        ShortCut = 113
        OnClick = SbrosMIClick
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object ExitMI: TMenuItem
        Caption = 'Выход'
        ShortCut = 27
        OnClick = ExitMIClick
      end
    end
    object N4: TMenuItem
      Caption = '&Параметры'
      object SndMI: TMenuItem
        Caption = 'Звук'
        Checked = True
        OnClick = SndMIClick
      end
      object AnimatMI: TMenuItem
        Caption = 'Анимация'
        Checked = True
        OnClick = AnimatMIClick
      end
      object ColorDesk: TMenuItem
        Caption = 'Цветной стол'
        Checked = True
        OnClick = ColorDeskClick
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object K1MI: TMenuItem
        Tag = 1
        Caption = 'Колода № 1'
        GroupIndex = 1
        RadioItem = True
        OnClick = K1MIClick
      end
      object K2MI: TMenuItem
        Tag = 2
        Caption = 'Колода № 2'
        GroupIndex = 1
        RadioItem = True
        OnClick = K1MIClick
      end
      object K3MI: TMenuItem
        Tag = 3
        Caption = 'Колода № 3'
        GroupIndex = 1
        RadioItem = True
        OnClick = K1MIClick
      end
      object K4MI: TMenuItem
        Tag = 4
        Caption = 'Колода № 4'
        GroupIndex = 1
        RadioItem = True
        OnClick = K1MIClick
      end
      object K5MI: TMenuItem
        Tag = 5
        Caption = 'Колода № 5'
        GroupIndex = 1
        RadioItem = True
        OnClick = K1MIClick
      end
      object N6: TMenuItem
        Caption = '-'
        GroupIndex = 1
      end
      object RandMI: TMenuItem
        Caption = 'Случайный выбор'
        GroupIndex = 1
        OnClick = RandMIClick
      end
    end
    object N2: TMenuItem
      Caption = '&?'
      object AboutMI: TMenuItem
        Caption = 'О программе...'
        OnClick = AboutMIClick
      end
    end
  end
end
