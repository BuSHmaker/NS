object fmCopyMenu: TfmCopyMenu
  Left = 236
  Top = 249
  ActiveControl = cbUser
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1085#1080#1077' '#1087#1086#1083#1085#1086#1084#1086#1095#1080#1081
  ClientHeight = 95
  ClientWidth = 363
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDestroy = FormDestroy
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 10
    Top = 0
    Width = 95
    Height = 16
    Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
  end
  object cbUser: TComboBox
    Left = 10
    Top = 20
    Width = 346
    Height = 24
    Style = csDropDownList
    ItemHeight = 16
    TabOrder = 0
  end
  object bbOK: TBitBtn
    Left = 158
    Top = 59
    Width = 92
    Height = 31
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
    OnClick = bbOKClick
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
  object bbCancel: TBitBtn
    Left = 256
    Top = 59
    Width = 92
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 24
    Top = 32
  end
  object spCopyUsers: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CopyUsers'
    Left = 104
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@UserNoOld'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@UserNoNew'
        ParamType = ptInput
      end>
  end
end
