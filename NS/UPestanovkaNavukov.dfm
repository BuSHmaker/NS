object fmPerestanovkanavukov: TfmPerestanovkanavukov
  Left = 391
  Top = 206
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1055#1077#1088#1077#1089#1090#1072#1085#1086#1074#1082#1072' '#1085#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1081' '#1085#1072#1074#1099#1082#1086#1074
  ClientHeight = 453
  ClientWidth = 306
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 306
    Height = 408
    Align = alClient
    TabOrder = 0
    object LBoxNavuki: TListBox
      Left = 2
      Top = 15
      Width = 302
      Height = 391
      Align = alClient
      DragMode = dmAutomatic
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 13
      ParentFont = False
      TabOrder = 0
      OnDragDrop = LBoxNavukiDragDrop
      OnDragOver = LBoxNavukiDragOver
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 408
    Width = 306
    Height = 45
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 48
      Top = 15
      Width = 93
      Height = 24
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 157
      Top = 14
      Width = 108
      Height = 24
      Cancel = True
      Caption = #1047#1072#1082#1088#1099#1090#1100
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object QNavuki: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * from NavukiTP '
      'order by  OrderNo')
    Macros = <>
    Left = 48
    Top = 40
    object QNavukiNavukNo: TAutoIncField
      FieldName = 'NavukNo'
      Origin = 'BASE.NavukiTP.NavukNo'
    end
    object QNavukiNameNavuk: TStringField
      FieldName = 'NameNavuk'
      Origin = 'BASE.NavukiTP.NameNavuk'
      FixedChar = True
      Size = 120
    end
    object QNavukiIspolzyetsja: TBooleanField
      FieldName = 'Ispolzyetsja'
      Origin = 'BASE.NavukiTP.Ispolzyetsja'
    end
  end
  object QDelNavuki: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Delete From NavukiTP where Ispolzyetsja =1'
      'Select * From NavukiTP')
    Macros = <>
    Left = 24
    Top = 120
  end
  object UpNavuki: TUpdateSQL
    ModifySQL.Strings = (
      
        'Update NavukiTP Set OrderNo=:OrderNo where NameNavuk = :Namenavu' +
        'k')
    InsertSQL.Strings = (
      
        'Insert Into NavukiTP  (NameNavuk, Ispolzyetsja) Values (:NameNav' +
        'uk, :Ispolzyetsja)')
    DeleteSQL.Strings = (
      'Delete From NavukiTP '
      '')
    Left = 144
    Top = 96
  end
end
