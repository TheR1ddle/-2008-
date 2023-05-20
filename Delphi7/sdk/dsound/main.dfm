object Form1: TForm1
  Left = 160
  Top = 168
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'DirectXAudio - пример'
  ClientHeight = 81
  ClientWidth = 405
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
  object btnOpen: TButton
    Left = 8
    Top = 8
    Width = 81
    Height = 23
    Caption = 'Открыть...'
    TabOrder = 0
    OnClick = btnOpenClick
  end
  object edFileName: TEdit
    Left = 96
    Top = 8
    Width = 297
    Height = 21
    Color = cl3DLight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    Text = 'Файл не загружен'
  end
  object chbLoop: TCheckBox
    Left = 8
    Top = 48
    Width = 81
    Height = 17
    Caption = 'Циклически'
    TabOrder = 2
  end
  object sbVolume: TScrollBar
    Left = 176
    Top = 56
    Width = 105
    Height = 17
    Max = 0
    Min = -10000
    PageSize = 0
    TabOrder = 3
    OnChange = sbVolumeChange
  end
  object sbPan: TScrollBar
    Left = 288
    Top = 56
    Width = 105
    Height = 17
    Max = 10000
    Min = -10000
    PageSize = 0
    TabOrder = 4
    OnChange = sbPanChange
  end
  object bbPlay: TBitBtn
    Left = 96
    Top = 48
    Width = 33
    Height = 25
    Enabled = False
    TabOrder = 5
    OnClick = bbPlayClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      33333333333333333333EEEEEEEEEEEEEEE333FFFFFFFFFFFFF3E00000000000
      00E337777777777777F3E0F77777777770E337F33333333337F3E0F333333333
      70E337F3333F333337F3E0F33303333370E337F3337FF33337F3E0F333003333
      70E337F33377FF3337F3E0F33300033370E337F333777FF337F3E0F333000033
      70E337F33377773337F3E0F33300033370E337F33377733337F3E0F333003333
      70E337F33377333337F3E0F33303333370E337F33373333337F3E0F333333333
      70E337F33333333337F3E0FFFFFFFFFFF0E337FFFFFFFFFFF7F3E00000000000
      00E33777777777777733EEEEEEEEEEEEEEE33333333333333333}
    NumGlyphs = 2
  end
  object bbStop: TBitBtn
    Left = 136
    Top = 48
    Width = 33
    Height = 25
    Enabled = False
    TabOrder = 6
    OnClick = bbStopClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      33333333333333333333EEEEEEEEEEEEEEE333FFFFFFFFFFFFF3E00000000000
      00E337777777777777F3E0F77777777770E337F33333333337F3E0F333333333
      70E337F33333333337F3E0F33333333370E337F333FFFFF337F3E0F330000033
      70E337F3377777F337F3E0F33000003370E337F3377777F337F3E0F330000033
      70E337F3377777F337F3E0F33000003370E337F3377777F337F3E0F330000033
      70E337F33777773337F3E0F33333333370E337F33333333337F3E0F333333333
      70E337F33333333337F3E0FFFFFFFFFFF0E337FFFFFFFFFFF7F3E00000000000
      00E33777777777777733EEEEEEEEEEEEEEE33333333333333333}
    NumGlyphs = 2
  end
  object odOpenFile: TOpenDialog
    Filter = 'Звуковые файлы Windows (*.wav)|*.wav'
    InitialDir = 'C:\WINDOWS\MEDIA'
    Left = 312
    Top = 8
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 55
    OnTimer = Timer1Timer
    Left = 256
    Top = 8
  end
end
